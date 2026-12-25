import 'package:serverpod/serverpod.dart' hide Order;
import 'package:serverpod_auth_idp_server/core.dart';

import '../auth/auth_helpers.dart';
import '../generated/protocol.dart';
import '../orders/order_queries.dart';

/// Admin-only endpoints for overview stats, accounts, stores, orders, and locations.
class AdminEndpoint extends Endpoint {
  static const _activeStatuses = {
    OrderStatus.placed,
    OrderStatus.accepted,
    OrderStatus.ready,
    OrderStatus.outForDelivery,
  };

  /// Returns overview dashboard statistics.
  Future<AdminStats> getStats(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.admin});

    final customers = await AppUser.db.count(
      session,
      where: (t) => t.role.equals(UserRole.customer),
    );
    final deliveryStaff = await AppUser.db.count(
      session,
      where: (t) => t.role.equals(UserRole.delivery),
    );
    final approvedStores = await Store.db.count(
      session,
      where: (t) => t.status.equals(StoreStatus.approved),
    );
    final pendingStores = await Store.db.count(
      session,
      where: (t) => t.status.equals(StoreStatus.pending),
    );
    final totalOrders = await Order.db.count(session);
    final activeOrders = await Order.db.count(
      session,
      where: (t) => t.status.inSet(_activeStatuses),
    );
    final delivered = await Order.db.find(
      session,
      where: (t) => t.status.equals(OrderStatus.delivered),
    );
    final revenue = delivered.fold<double>(0, (sum, o) => sum + o.total);

    return AdminStats(
      customers: customers,
      deliveryStaff: deliveryStaff,
      approvedStores: approvedStores,
      pendingStores: pendingStores,
      totalOrders: totalOrders,
      activeOrders: activeOrders,
      deliveredOrders: delivered.length,
      revenue: revenue,
    );
  }

  /// Lists all users ordered by role then name.
  Future<List<UserInfo>> listUsers(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    final users = await AppUser.db.find(
      session,
      orderByList: (t) => [t.role.asc(), t.name.asc()],
    );
    return users
        .map(
          (u) => UserInfo(
            id: u.id!,
            name: u.name,
            email: u.email,
            role: u.role,
          ),
        )
        .toList();
  }

  /// Creates a storekeeper (with an approved store) or a delivery account.
  Future<UserInfo> createUser(
    Session session,
    String name,
    String email,
    String password,
    UserRole role, {
    String? storeName,
    String? storeLocation,
  }) async {
    await requireCurrentUser(session, roles: {UserRole.admin});

    if (role != UserRole.storekeeper && role != UserRole.delivery) {
      throw UnikartException(
        message: 'Role must be storekeeper or delivery',
        code: 400,
      );
    }

    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanStoreName = (storeName ?? '').trim();
    final cleanStoreLocation = (storeLocation ?? '').trim();

    if (cleanName.isEmpty || cleanEmail.isEmpty || password.length < 6) {
      throw UnikartException(
        message: 'Name, email and a password of 6+ characters are required',
        code: 400,
      );
    }
    if (role == UserRole.storekeeper &&
        (cleanStoreName.isEmpty || cleanStoreLocation.isEmpty)) {
      throw UnikartException(
        message: 'Store name and store location are required for a storekeeper',
        code: 400,
      );
    }

    final existing = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (existing != null) {
      throw UnikartException(
        message: 'This email is already registered',
        code: 409,
      );
    }

    final created = await session.db.transaction((tx) async {
      final user = await createUniKartAccount(
        session,
        name: cleanName,
        email: cleanEmail,
        password: password,
        role: role,
        transaction: tx,
      );
      if (role == UserRole.storekeeper) {
        await Store.db.insertRow(
          session,
          Store(
            name: cleanStoreName,
            location: cleanStoreLocation,
            ownerId: user.id!,
            status: StoreStatus.approved,
          ),
          transaction: tx,
        );
      }
      return user;
    });

    return UserInfo(
      id: created.id!,
      name: created.name,
      email: created.email,
      role: created.role,
    );
  }

  /// Deletes a non-admin user if they have no orders or stores linked.
  Future<void> deleteUser(Session session, int userId) async {
    await requireCurrentUser(session, roles: {UserRole.admin});

    final user = await AppUser.db.findById(session, userId);
    if (user == null) {
      throw UnikartException(message: 'User not found', code: 404);
    }
    if (user.role == UserRole.admin) {
      throw UnikartException(
        message: 'Admin accounts cannot be deleted',
        code: 400,
      );
    }

    final orderCount = await Order.db.count(
      session,
      where: (t) => t.userId.equals(userId) | t.deliveryId.equals(userId),
    );
    final storeCount = await Store.db.count(
      session,
      where: (t) => t.ownerId.equals(userId),
    );
    if (orderCount + storeCount > 0) {
      throw UnikartException(
        message:
            'This user has orders or owns a store, so the account cannot be deleted. Remove the store first.',
        code: 409,
      );
    }

    await session.db.transaction((tx) async {
      await AppUser.db.deleteRow(session, user, transaction: tx);
      await AuthUser.db.deleteWhere(
        session,
        where: (t) => t.id.equals(user.authUserId),
        transaction: tx,
      );
    });
  }

  /// Lists all stores (approved and pending/suspended) with owner & counts.
  Future<List<StoreSummary>> listStores(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.admin});

    final stores = await Store.db.find(session, orderBy: (t) => t.id);
    if (stores.isEmpty) return [];

    final ownerIds = stores.map((s) => s.ownerId).toSet();
    final owners = await AppUser.db.find(
      session,
      where: (t) => t.id.inSet(ownerIds),
    );
    final ownerById = {for (final o in owners) o.id!: o};

    final summaries = <StoreSummary>[];
    for (final s in stores) {
      final productCount = await Product.db.count(
        session,
        where: (t) => t.storeId.equals(s.id!),
      );
      final orderCount = await Order.db.count(
        session,
        where: (t) => t.storeId.equals(s.id!),
      );
      summaries.add(
        StoreSummary(
          id: s.id!,
          name: s.name,
          location: s.location,
          status: s.status,
          ownerName: ownerById[s.ownerId]?.name ?? 'Unknown',
          productCount: productCount,
          orderCount: orderCount,
        ),
      );
    }
    return summaries;
  }

  /// Approves or suspends a store.
  Future<Store> updateStoreStatus(
    Session session,
    int storeId,
    StoreStatus status,
  ) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    final store = await Store.db.findById(session, storeId);
    if (store == null) {
      throw UnikartException(message: 'Store not found', code: 404);
    }
    return Store.db.updateRow(session, store.copyWith(status: status));
  }

  /// Deletes a store and its products if it has no order history.
  Future<void> deleteStore(Session session, int storeId) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    final store = await Store.db.findById(session, storeId);
    if (store == null) {
      throw UnikartException(message: 'Store not found', code: 404);
    }

    final orderCount = await Order.db.count(
      session,
      where: (t) => t.storeId.equals(storeId),
    );
    if (orderCount > 0) {
      throw UnikartException(
        message:
            'This store has order history. Suspend it instead of deleting it.',
        code: 409,
      );
    }

    await session.db.transaction((tx) async {
      await Product.db.deleteWhere(
        session,
        where: (t) => t.storeId.equals(storeId),
        transaction: tx,
      );
      await Store.db.deleteRow(session, store, transaction: tx);
    });
  }

  /// Returns the latest 200 orders across all stores for admin monitoring.
  Future<List<OrderView>> listOrders(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    final orders = await Order.db.find(
      session,
      orderBy: (t) => t.id.desc(),
      limit: 200,
    );
    return buildOrderViews(session, orders);
  }

  /// Lists all campus delivery locations.
  Future<List<Location>> listLocations(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    return Location.db.find(
      session,
      orderByList: (t) => [t.type.asc(), t.name.asc()],
    );
  }

  /// Adds a predefined campus delivery location.
  Future<Location> addLocation(
    Session session,
    String name,
    LocationType type,
  ) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    final cleanName = name.trim();
    if (cleanName.isEmpty) {
      throw UnikartException(
        message: 'Enter a location name',
        code: 400,
      );
    }
    return Location.db.insertRow(
      session,
      Location(name: cleanName, type: type),
    );
  }

  /// Deletes a campus delivery location if no existing orders reference it.
  Future<void> deleteLocation(Session session, int locationId) async {
    await requireCurrentUser(session, roles: {UserRole.admin});
    final location = await Location.db.findById(session, locationId);
    if (location == null) {
      throw UnikartException(message: 'Location not found', code: 404);
    }

    final used = await Order.db.count(
      session,
      where: (t) => t.locationId.equals(locationId),
    );
    if (used > 0) {
      throw UnikartException(
        message:
            'This location is used by existing orders and cannot be deleted',
        code: 409,
      );
    }
    await Location.db.deleteRow(session, location);
  }
}
