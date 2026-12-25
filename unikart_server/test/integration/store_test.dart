import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';
import 'package:unikart_server/src/generated/protocol.dart';
import 'package:unikart_server/src/seed.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given seeded storekeeper accounts',
    (sessionBuilder, endpoints) {
    late AppUser student;
    late AppUser shop1;
    late AppUser shop2;
    late Store store1;
    late Location location;
    late Product notebook;

    setUpAll(() async {
      AuthServices.set(
        tokenManagerBuilders: [JwtConfigFromPasswords()],
        identityProviderBuilders: [
          ServerpodCloudEmailIdpConfig(appDisplayName: 'unikart'),
        ],
      );
      final session = sessionBuilder.build();
      await seedDemoDataWithSession(
        session,
        demoPassword: 'test-demo-value',
        adminPassword: 'test-admin-value',
      );
      student = (await AppUser.db.findFirstRow(
        session,
        where: (t) => t.email.equals('student@unikart.com'),
      ))!;
      shop1 = (await AppUser.db.findFirstRow(
        session,
        where: (t) => t.email.equals('shop1@unikart.com'),
      ))!;
      shop2 = (await AppUser.db.findFirstRow(
        session,
        where: (t) => t.email.equals('shop2@unikart.com'),
      ))!;
      store1 = (await Store.db.findFirstRow(
        session,
        where: (t) => t.ownerId.equals(shop1.id!),
      ))!;
      location = (await Location.db.findFirstRow(session))!;
      notebook = (await Product.db.findFirstRow(
        session,
        where: (t) => t.name.equals('A4 Notebook (200 pages)'),
      ))!;
    });

    test(
      'rejecting an order returns stock and blocks invalid transitions',
      () async {
        final studentSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        final shop1Session = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            shop1.authUserId.uuid,
            {},
          ),
        );
        final shop2Session = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            shop2.authUserId.uuid,
            {},
          ),
        );

        final initialStock = notebook.stock;
        final order = await endpoints.order.placeOrder(
          studentSession,
          store1.id!,
          location.id!,
          [CartItemInput(productId: notebook.id!, quantity: 4)],
        );

        // Store 2 cannot touch Store 1's order.
        await expectLater(
          endpoints.store.updateOrderStatus(
            shop2Session,
            order.id,
            OrderStatus.accepted,
          ),
          throwsA(
            isA<UnikartException>().having((e) => e.code, 'code', 404),
          ),
        );

        // Cannot skip directly from placed to ready.
        await expectLater(
          endpoints.store.updateOrderStatus(
            shop1Session,
            order.id,
            OrderStatus.ready,
          ),
          throwsA(
            isA<UnikartException>().having((e) => e.code, 'code', 400),
          ),
        );

        // Rejecting restores stock.
        final rejected = await endpoints.store.updateOrderStatus(
          shop1Session,
          order.id,
          OrderStatus.rejected,
        );
        expect(rejected.status, OrderStatus.rejected);

        final afterReject = await Product.db.findById(
          sessionBuilder.build(),
          notebook.id!,
        );
        expect(afterReject!.stock, initialStock);
      },
    );

    test(
      'storekeeper can accept, mark ready, add and update products',
      () async {
        final studentSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        final shop1Session = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            shop1.authUserId.uuid,
            {},
          ),
        );

        final order = await endpoints.order.placeOrder(
          studentSession,
          store1.id!,
          location.id!,
          [CartItemInput(productId: notebook.id!, quantity: 1)],
        );

        final accepted = await endpoints.store.updateOrderStatus(
          shop1Session,
          order.id,
          OrderStatus.accepted,
        );
        expect(accepted.status, OrderStatus.accepted);

        final ready = await endpoints.store.updateOrderStatus(
          shop1Session,
          order.id,
          OrderStatus.ready,
        );
        expect(ready.status, OrderStatus.ready);

        final added = await endpoints.store.addProduct(
          shop1Session,
          'Highlighter Set',
          'Pens',
          85,
          15,
        );
        final updated = await endpoints.store.updateProduct(
          shop1Session,
          added.id!,
          90,
          20,
        );
        expect(updated.price, 90);
        expect(updated.stock, 20);
      },
    );
  }, rollbackDatabase: RollbackDatabase.afterAll);
}
