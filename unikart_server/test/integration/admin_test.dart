import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';
import 'package:unikart_server/src/generated/protocol.dart';
import 'package:unikart_server/src/seed.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given an admin and non-admin accounts',
    (sessionBuilder, endpoints) {
      late AppUser admin;
      late AppUser student;
      late AppUser driver;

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
        admin = (await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals('admin@unikart.com'),
        ))!;
        student = (await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals('student@unikart.com'),
        ))!;
        driver = (await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals('delivery@unikart.com'),
        ))!;
      });

      test('non-admin cannot access admin endpoints', () async {
        final studentSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        await expectLater(
          endpoints.admin.getStats(studentSession),
          throwsA(
            isA<UnikartException>().having((e) => e.code, 'code', 403),
          ),
        );
      });

      test(
        'admin can view stats, create/suspend/delete store, and manage locations',
        () async {
          final adminSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              admin.authUserId.uuid,
              {Scope.admin},
            ),
          );
          final studentSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              student.authUserId.uuid,
              {},
            ),
          );
          final driverSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              driver.authUserId.uuid,
              {},
            ),
          );

          final createdOwner = await endpoints.admin.createUser(
            adminSession,
            'Snacks Owner',
            'snacks@unikart.com',
            'tempPass123',
            UserRole.storekeeper,
            storeName: 'Campus Canteen',
            storeLocation: 'Hostel Road',
          );
          expect(createdOwner.role, UserRole.storekeeper);

          var stores = await endpoints.admin.listStores(adminSession);
          final canteen = stores.firstWhere((s) => s.name == 'Campus Canteen');
          expect(canteen.status, StoreStatus.approved);

          await endpoints.admin.updateStoreStatus(
            adminSession,
            canteen.id,
            StoreStatus.pending,
          );
          final publicStores = await endpoints.catalog.getStores(
            sessionBuilder,
          );
          expect(
            publicStores.any((s) => s.name == 'Campus Canteen'),
            isFalse,
          );

          await endpoints.admin.deleteStore(adminSession, canteen.id);
          await endpoints.admin.deleteUser(adminSession, createdOwner.id);

          final newLoc = await endpoints.admin.addLocation(
            adminSession,
            'ECE Department - Room 102',
            LocationType.department,
          );
          await endpoints.admin.deleteLocation(adminSession, newLoc.id!);

          // Place & deliver an order to verify revenue stat.
          final session = sessionBuilder.build();
          final store1 = (await Store.db.findFirstRow(
            session,
            where: (t) => t.name.equals('Campus Stationery'),
          ))!;
          final shop1 = (await AppUser.db.findFirstRow(
            session,
            where: (t) => t.email.equals('shop1@unikart.com'),
          ))!;
          final shopSession = sessionBuilder.copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              shop1.authUserId.uuid,
              {},
            ),
          );
          final loc = (await Location.db.findFirstRow(session))!;
          final pen = (await Product.db.findFirstRow(
            session,
            where: (t) => t.name.equals('Blue Gel Pen (pack of 5)'),
          ))!;

          final order = await endpoints.order.placeOrder(
            studentSession,
            store1.id!,
            loc.id!,
            [CartItemInput(productId: pen.id!, quantity: 2)],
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
          await endpoints.delivery.pickupOrder(driverSession, order.id);
          await endpoints.delivery.deliverOrder(driverSession, order.id);

          final stats = await endpoints.admin.getStats(adminSession);
          expect(stats.deliveredOrders, 1);
          expect(stats.revenue, 100);
        },
      );
    },
    rollbackDatabase: RollbackDatabase.afterAll,
  );
}
