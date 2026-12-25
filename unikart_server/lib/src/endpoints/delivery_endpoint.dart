import 'package:serverpod/serverpod.dart' hide Order;

import '../auth/auth_helpers.dart';
import '../generated/protocol.dart';
import '../orders/order_queries.dart';

/// Delivery-staff endpoints for viewing, claiming, and completing deliveries.
class DeliveryEndpoint extends Endpoint {
  /// Returns ready orders that have not been claimed by any delivery person.
  Future<List<OrderView>> availableOrders(Session session) async {
    await requireCurrentUser(session, roles: {UserRole.delivery});
    final orders = await Order.db.find(
      session,
      where: (t) =>
          t.status.equals(OrderStatus.ready) & t.deliveryId.equals(null),
      orderBy: (t) => t.id.asc(),
    );
    return buildOrderViews(session, orders);
  }

  /// Returns orders assigned to the signed-in delivery person (active and done).
  Future<List<OrderView>> myDeliveries(Session session) async {
    final user = await requireCurrentUser(session, roles: {UserRole.delivery});
    final orders = await Order.db.find(
      session,
      where: (t) => t.deliveryId.equals(user.id!),
      orderBy: (t) => t.id.desc(),
    );
    return buildOrderViews(session, orders);
  }

  /// Claims a ready order atomically so only one delivery person can pick it up.
  Future<OrderView> pickupOrder(Session session, int orderId) async {
    final user = await requireCurrentUser(session, roles: {UserRole.delivery});

    return session.db.transaction((tx) async {
      final order = await Order.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(orderId) &
            t.status.equals(OrderStatus.ready) &
            t.deliveryId.equals(null),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (order == null) {
        throw UnikartException(
          message: 'This order is no longer available',
          code: 409,
        );
      }

      final updated = await Order.db.updateRow(
        session,
        order.copyWith(
          status: OrderStatus.outForDelivery,
          deliveryId: user.id!,
        ),
        transaction: tx,
      );
      final views = await buildOrderViews(session, [updated], transaction: tx);
      return views.single;
    });
  }

  /// Marks an order assigned to the signed-in delivery person as delivered.
  Future<OrderView> deliverOrder(Session session, int orderId) async {
    final user = await requireCurrentUser(session, roles: {UserRole.delivery});

    return session.db.transaction((tx) async {
      final order = await Order.db.findFirstRow(
        session,
        where: (t) =>
            t.id.equals(orderId) &
            t.deliveryId.equals(user.id!) &
            t.status.equals(OrderStatus.outForDelivery),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (order == null) {
        throw UnikartException(
          message: 'You cannot mark this order as delivered',
          code: 400,
        );
      }

      final updated = await Order.db.updateRow(
        session,
        order.copyWith(status: OrderStatus.delivered),
        transaction: tx,
      );
      final views = await buildOrderViews(session, [updated], transaction: tx);
      return views.single;
    });
  }
}
