import 'package:serverpod/serverpod.dart' hide Order;

import '../generated/protocol.dart';

/// Status transitions allowed in UniKart's order workflow.
const Map<OrderStatus, Set<OrderStatus>> allowedOrderTransitions = {
  OrderStatus.placed: {OrderStatus.accepted, OrderStatus.rejected},
  OrderStatus.accepted: {OrderStatus.ready},
  OrderStatus.ready: {OrderStatus.outForDelivery},
  OrderStatus.outForDelivery: {OrderStatus.delivered},
  OrderStatus.delivered: {},
  OrderStatus.rejected: {},
};

/// Returns true when changing an order from [from] to [to] is allowed.
bool isValidOrderTransition(OrderStatus from, OrderStatus to) {
  return allowedOrderTransitions[from]?.contains(to) ?? false;
}

/// Builds [OrderView] DTOs for [orders] using batched queries (no N+1).
Future<List<OrderView>> buildOrderViews(
  Session session,
  List<Order> orders, {
  Transaction? transaction,
}) async {
  if (orders.isEmpty) return [];

  final orderIds = orders.map((o) => o.id!).toSet();
  final storeIds = orders.map((o) => o.storeId).toSet();
  final locationIds = orders.map((o) => o.locationId).toSet();
  final userIds = <int>{
    ...orders.map((o) => o.userId),
    ...orders.map((o) => o.deliveryId).nonNulls,
  };

  final stores = await Store.db.find(
    session,
    where: (t) => t.id.inSet(storeIds),
    transaction: transaction,
  );
  final storeById = {for (final s in stores) s.id!: s};

  final locations = await Location.db.find(
    session,
    where: (t) => t.id.inSet(locationIds),
    transaction: transaction,
  );
  final locationById = {for (final l in locations) l.id!: l};

  final users = await AppUser.db.find(
    session,
    where: (t) => t.id.inSet(userIds),
    transaction: transaction,
  );
  final userById = {for (final u in users) u.id!: u};

  final items = await OrderItem.db.find(
    session,
    where: (t) => t.orderId.inSet(orderIds),
    orderBy: (t) => t.id,
    transaction: transaction,
  );
  final productIds = items.map((i) => i.productId).toSet();
  final products = productIds.isEmpty
      ? <Product>[]
      : await Product.db.find(
          session,
          where: (t) => t.id.inSet(productIds),
          transaction: transaction,
        );
  final productById = {for (final p in products) p.id!: p};

  final itemsByOrder = <int, List<OrderItemView>>{};
  for (final item in items) {
    final product = productById[item.productId];
    itemsByOrder
        .putIfAbsent(item.orderId, () => [])
        .add(
          OrderItemView(
            productId: item.productId,
            name: product?.name ?? 'Product #${item.productId}',
            quantity: item.quantity,
            price: item.price,
          ),
        );
  }

  return orders.map((order) {
    final store = storeById[order.storeId];
    final location = locationById[order.locationId];
    final customer = userById[order.userId];
    final delivery = order.deliveryId == null
        ? null
        : userById[order.deliveryId!];
    return OrderView(
      id: order.id!,
      storeId: order.storeId,
      storeName: store?.name ?? 'Store #${order.storeId}',
      storeLocation: store?.location ?? '',
      locationId: order.locationId,
      locationName: location?.name ?? 'Location #${order.locationId}',
      customerName: customer?.name ?? 'Customer',
      deliveryName: delivery?.name,
      total: order.total,
      status: order.status,
      createdAt: order.createdAt,
      items: itemsByOrder[order.id!] ?? const [],
    );
  }).toList();
}
