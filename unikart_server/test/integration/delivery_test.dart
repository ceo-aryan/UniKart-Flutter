import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';
import 'package:unikart_server/src/auth/auth_helpers.dart';
import 'package:unikart_server/src/generated/protocol.dart';
import 'package:unikart_server/src/seed.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given a ready order and two delivery drivers',
    (sessionBuilder, endpoints) {
      late AppUser student;
      late AppUser shop1;
      late AppUser driver1;
      late AppUser driver2;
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
        driver1 = (await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals('delivery@unikart.com'),
        ))!;
        driver2 = await createUniKartAccount(
          session,
          name: 'Second Driver',
          email: 'delivery2@unikart.com',
          password: 'test-demo-value',
          role: UserRole.delivery,
        );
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

      test('only one driver can claim the order and deliver it', () async {
        final studentSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        final shopSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            shop1.authUserId.uuid,
            {},
          ),
        );
        final d1 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            driver1.authUserId.uuid,
            {},
          ),
        );
        final d2 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            driver2.authUserId.uuid,
            {},
          ),
        );

        final order = await endpoints.order.placeOrder(
          studentSession,
          store1.id!,
          location.id!,
          [CartItemInput(productId: notebook.id!, quantity: 1)],
        );
        await endpoints.store.updateOrderStatus(
          shopSession,
          order.id,
          OrderStatus.accepted,
        );
        await endpoints.store.updateOrderStatus(
          shopSession,
          order.id,
          OrderStatus.ready,
        );

        final results = await Future.wait([
          endpoints.delivery
              .pickupOrder(d1, order.id)
              .then<Object?>((o) => o)
              .catchError((Object e) => e),
          endpoints.delivery
              .pickupOrder(d2, order.id)
              .then<Object?>((o) => o)
              .catchError((Object e) => e),
        ]);

        final winners = results.whereType<OrderView>().toList();
        final losers = results.whereType<UnikartException>().toList();
        expect(winners, hasLength(1));
        expect(losers, hasLength(1));
        expect(losers.first.code, 409);

        final winnerSession = winners.first.deliveryName == driver1.name
            ? d1
            : d2;
        final loserSession = winners.first.deliveryName == driver1.name
            ? d2
            : d1;

        // Losing driver cannot mark it delivered.
        await expectLater(
          endpoints.delivery.deliverOrder(loserSession, order.id),
          throwsA(
            isA<UnikartException>().having((e) => e.code, 'code', 400),
          ),
        );

        final delivered = await endpoints.delivery.deliverOrder(
          winnerSession,
          order.id,
        );
        expect(delivered.status, OrderStatus.delivered);
      });
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
