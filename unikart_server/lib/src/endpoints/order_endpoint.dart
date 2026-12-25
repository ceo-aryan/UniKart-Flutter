import 'package:serverpod/serverpod.dart' hide Order;

import '../auth/auth_helpers.dart';
import '../generated/protocol.dart';
import '../orders/order_queries.dart';

/// Customer location and ordering endpoints.
class OrderEndpoint extends Endpoint {
  /// Returns predefined campus delivery locations for checkout.
  Future<List<Location>> getLocations(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.customer});
    return Location.db.find(
      session,
      orderByList: (t) => [t.type.asc(), t.name.asc()],
    );
  }

  /// Places an order inside a single database transaction.
  ///
  /// The client sends only product ids and quantities. Prices and totals are
  /// always calculated from the database. Product rows are locked with
  /// `FOR UPDATE` in sorted id order to prevent overselling under concurrency.
  Future<OrderView> placeOrder(
    Session session,
    int storeId,
    int locationId,
    List<CartItemInput> items,
  ) async {
    final user = await requireCurrentUser(session, roles: {UserRole.customer});

    if (items.isEmpty) {
      throw UnikartException(
        message: 'Store, location and at least one item are required',
        code: 400,
      );
    }

    // Merge duplicate product ids and enforce 1..100 quantity per item.
    final wanted = <int, int>{};
    for (final item in items) {
      if (item.productId <= 0 || item.quantity < 1 || item.quantity > 100) {
        throw UnikartException(message: 'Invalid item in order', code: 400);
      }
      final merged = (wanted[item.productId] ?? 0) + item.quantity;
      if (merged > 100) {
        throw UnikartException(
          message: 'Maximum quantity is 100 per item',
          code: 400,
        );
      }
      wanted[item.productId] = merged;
    }

    final store = await Store.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(storeId) & t.status.equals(StoreStatus.approved),
    );
    if (store == null) {
      throw UnikartException(message: 'Store is not available', code: 400);
    }

    final location = await Location.db.findById(session, locationId);
    if (location == null) {
      throw UnikartException(
        message: 'Please choose a valid delivery location',
        code: 400,
      );
    }

    final sortedProductIds = wanted.keys.toList()..sort();
    final productIdSet = sortedProductIds.toSet();

    return session.db.transaction((tx) async {
      // Lock product rows in ascending id order to avoid deadlocks and races.
      final lockedProducts = await Product.db.find(
        session,
        where: (t) => t.id.inSet(productIdSet) & t.storeId.equals(store.id!),
        orderBy: (t) => t.id,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      final productById = {for (final p in lockedProducts) p.id!: p};

      var total = 0.0;
      final lines = <({Product product, int quantity})>[];
      for (final productId in sortedProductIds) {
        final qty = wanted[productId]!;
        final product = productById[productId];
        if (product == null) {
          throw UnikartException(
            message: 'A product in your cart is no longer available',
            code: 400,
          );
        }
        if (product.stock < qty) {
          throw UnikartException(
            message:
                'Not enough stock for "${product.name}" '
                '(only ${product.stock} left)',
            code: 400,
          );
        }
        total += product.price * qty;
        lines.add((product: product, quantity: qty));
      }

      final order = await Order.db.insertRow(
        session,
        Order(
          userId: user.id!,
          storeId: store.id!,
          locationId: location.id!,
          total: total,
          status: OrderStatus.placed,
        ),
        transaction: tx,
      );

      for (final line in lines) {
        await OrderItem.db.insertRow(
          session,
          OrderItem(
            orderId: order.id!,
            productId: line.product.id!,
            quantity: line.quantity,
            price: line.product.price,
          ),
          transaction: tx,
        );
        await Product.db.updateRow(
          session,
          line.product.copyWith(stock: line.product.stock - line.quantity),
          transaction: tx,
        );
      }

      final views = await buildOrderViews(session, [order], transaction: tx);
      return views.single;
    });
  }

  /// Returns the signed-in customer's orders, newest first.
  Future<List<OrderView>> myOrders(Session session) async {
    final user = await requireCurrentUser(session, roles: {UserRole.customer});
    final orders = await Order.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
      orderBy: (t) => t.id.desc(),
    );
    return buildOrderViews(session, orders);
  }
}
