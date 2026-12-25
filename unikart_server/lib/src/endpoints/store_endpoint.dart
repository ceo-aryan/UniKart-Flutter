import 'package:serverpod/serverpod.dart' hide Order;

import '../auth/auth_helpers.dart';
import '../generated/protocol.dart';
import '../orders/order_queries.dart';

/// Storekeeper-only endpoints for managing their own store's orders and stock.
class StoreEndpoint extends Endpoint {
  Future<Store> _requireOwnStore(Session session) async {
    final user = await requireCurrentUser(
      session,
      roles: {UserRole.storekeeper},
    );
    final store = await Store.db.findFirstRow(
      session,
      where: (t) => t.ownerId.equals(user.id!),
    );
    if (store == null) {
      throw UnikartException(
        message: 'No store is linked to your account',
        code: 404,
      );
    }
    return store;
  }

  /// Returns the store owned by the signed-in storekeeper.
  Future<Store> myStore(Session session) => _requireOwnStore(session);

  /// Returns all orders for the storekeeper's store, newest first.
  Future<List<OrderView>> getOrders(Session session) async {
    final store = await _requireOwnStore(session);
    final orders = await Order.db.find(
      session,
      where: (t) => t.storeId.equals(store.id!),
      orderBy: (t) => t.id.desc(),
    );
    return buildOrderViews(session, orders);
  }

  static const Map<OrderStatus, Set<OrderStatus>> _storekeeperTransitions = {
    OrderStatus.placed: {OrderStatus.accepted, OrderStatus.rejected},
    OrderStatus.accepted: {OrderStatus.ready},
  };

  /// Updates an order's status for the storekeeper's own store.
  ///
  /// Rejecting an order restores all item quantities back to product stock
  /// inside the same database transaction.
  Future<OrderView> updateOrderStatus(
    Session session,
    int orderId,
    OrderStatus newStatus,
  ) async {
    final store = await _requireOwnStore(session);

    return session.db.transaction((tx) async {
      final order = await Order.db.findFirstRow(
        session,
        where: (t) => t.id.equals(orderId) & t.storeId.equals(store.id!),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (order == null) {
        throw UnikartException(message: 'Order not found', code: 404);
      }

      final allowed = _storekeeperTransitions[order.status] ?? const {};
      if (!allowed.contains(newStatus)) {
        throw UnikartException(
          message:
              'Cannot change an order from "${order.status.name}" '
              'to "${newStatus.name}"',
          code: 400,
        );
      }

      final updated = await Order.db.updateRow(
        session,
        order.copyWith(status: newStatus),
        transaction: tx,
      );

      if (newStatus == OrderStatus.rejected) {
        final items = await OrderItem.db.find(
          session,
          where: (t) => t.orderId.equals(order.id!),
          orderBy: (t) => t.productId,
          transaction: tx,
        );
        final qtyByProduct = <int, int>{};
        for (final item in items) {
          qtyByProduct[item.productId] =
              (qtyByProduct[item.productId] ?? 0) + item.quantity;
        }
        final sortedIds = qtyByProduct.keys.toList()..sort();
        if (sortedIds.isNotEmpty) {
          final products = await Product.db.find(
            session,
            where: (t) => t.id.inSet(sortedIds.toSet()),
            orderBy: (t) => t.id,
            lockMode: LockMode.forUpdate,
            transaction: tx,
          );
          for (final product in products) {
            final restoreQty = qtyByProduct[product.id!]!;
            await Product.db.updateRow(
              session,
              product.copyWith(stock: product.stock + restoreQty),
              transaction: tx,
            );
          }
        }
      }

      final views = await buildOrderViews(session, [updated], transaction: tx);
      return views.single;
    });
  }

  /// Lists all products belonging to the storekeeper's store.
  Future<List<Product>> getProducts(Session session) async {
    final store = await _requireOwnStore(session);
    return Product.db.find(
      session,
      where: (t) => t.storeId.equals(store.id!),
      orderBy: (t) => t.name,
    );
  }

  /// Adds a new product to the storekeeper's store.
  Future<Product> addProduct(
    Session session,
    String name,
    String category,
    double price,
    int stock,
  ) async {
    final store = await _requireOwnStore(session);
    final cleanName = name.trim();
    final cleanCategory = category.trim();
    if (cleanName.isEmpty || cleanCategory.isEmpty) {
      throw UnikartException(
        message: 'Name and category are required',
        code: 400,
      );
    }
    if (price <= 0 || stock < 0) {
      throw UnikartException(
        message: 'Enter a valid price and stock',
        code: 400,
      );
    }

    return Product.db.insertRow(
      session,
      Product(
        storeId: store.id!,
        name: cleanName,
        category: cleanCategory,
        price: price,
        stock: stock,
      ),
    );
  }

  /// Updates price and stock for a product owned by the storekeeper's store.
  Future<Product> updateProduct(
    Session session,
    int productId,
    double price,
    int stock,
  ) async {
    final store = await _requireOwnStore(session);
    if (price <= 0 || stock < 0) {
      throw UnikartException(
        message: 'Enter a valid price and stock',
        code: 400,
      );
    }

    final product = await Product.db.findFirstRow(
      session,
      where: (t) => t.id.equals(productId) & t.storeId.equals(store.id!),
    );
    if (product == null) {
      throw UnikartException(message: 'Product not found', code: 404);
    }

    return Product.db.updateRow(
      session,
      product.copyWith(price: price, stock: stock),
    );
  }
}
