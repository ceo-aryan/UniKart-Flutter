import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';
import 'package:unikart_server/src/generated/protocol.dart';
import 'package:unikart_server/src/seed.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Given seeded UniKart catalog and customer accounts',
    (sessionBuilder, endpoints) {
      late AppUser student;
      late AppUser shopOwner;
      late Store stationery;
      late Product limitedProduct;
      late Location location;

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
        shopOwner = (await AppUser.db.findFirstRow(
          session,
          where: (t) => t.email.equals('shop1@unikart.com'),
        ))!;
        stationery = (await Store.db.findFirstRow(
          session,
          where: (t) => t.name.equals('Campus Stationery'),
        ))!;
        location = (await Location.db.findFirstRow(session))!;
        limitedProduct = await Product.db.insertRow(
          session,
          Product(
            storeId: stationery.id!,
            name: 'Last Limited Marker',
            category: 'Pens',
            price: 100,
            stock: 1,
          ),
        );
      });

      test('guests can browse approved stores and filter products', () async {
        final stores = await endpoints.catalog.getStores(sessionBuilder);
        expect(stores.length, 2);

        final res = await endpoints.catalog.getStoreProducts(
          sessionBuilder,
          stationery.id!,
          search: 'notebook',
        );
        expect(res.products, hasLength(1));
        expect(res.products.first.name, contains('Notebook'));
        expect(res.categories, contains('Notebooks'));
      });

      test(
        'unauthenticated users cannot view locations or place orders',
        () async {
          await expectLater(
            endpoints.order.getLocations(sessionBuilder),
            throwsA(
              isA<UnikartException>().having((e) => e.code, 'code', 401),
            ),
          );
          await expectLater(
            endpoints.order.placeOrder(
              sessionBuilder,
              stationery.id!,
              location.id!,
              [CartItemInput(productId: limitedProduct.id!, quantity: 1)],
            ),
            throwsA(
              isA<UnikartException>().having((e) => e.code, 'code', 401),
            ),
          );
        },
      );

      test('storekeeper cannot place customer orders', () async {
        final shopSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            shopOwner.authUserId.uuid,
            {},
          ),
        );
        await expectLater(
          endpoints.order.placeOrder(
            shopSession,
            stationery.id!,
            location.id!,
            [CartItemInput(productId: limitedProduct.id!, quantity: 1)],
          ),
          throwsA(
            isA<UnikartException>().having((e) => e.code, 'code', 403),
          ),
        );
      });

      test('merges duplicate items and computes server-side total', () async {
        final studentSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        final session = sessionBuilder.build();
        final notebook = (await Product.db.findFirstRow(
          session,
          where: (t) => t.name.equals('A4 Notebook (200 pages)'),
        ))!;
        final initialStock = notebook.stock;

        final order = await endpoints.order.placeOrder(
          studentSession,
          stationery.id!,
          location.id!,
          [
            CartItemInput(productId: notebook.id!, quantity: 2),
            CartItemInput(productId: notebook.id!, quantity: 3),
          ],
        );

        expect(order.total, 60 * 5);
        expect(order.items, hasLength(1));
        expect(order.items.first.quantity, 5);
        expect(order.status, OrderStatus.placed);

        final updatedNotebook = await Product.db.findById(
          session,
          notebook.id!,
        );
        expect(updatedNotebook!.stock, initialStock - 5);
      });

      test('rejects invalid quantity above 100 after merging', () async {
        final studentSession = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        await expectLater(
          endpoints.order.placeOrder(
            studentSession,
            stationery.id!,
            location.id!,
            [
              CartItemInput(productId: limitedProduct.id!, quantity: 60),
              CartItemInput(productId: limitedProduct.id!, quantity: 50),
            ],
          ),
          throwsA(
            isA<UnikartException>().having((e) => e.code, 'code', 400),
          ),
        );
      });

      test('concurrent orders for last item allow only one winner', () async {
        final s1 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );
        final s2 = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            student.authUserId.uuid,
            {},
          ),
        );

        final results = await Future.wait([
          endpoints.order
              .placeOrder(
                s1,
                stationery.id!,
                location.id!,
                [CartItemInput(productId: limitedProduct.id!, quantity: 1)],
              )
              .then<Object?>((o) => o)
              .catchError((Object e) => e),
          endpoints.order
              .placeOrder(
                s2,
                stationery.id!,
                location.id!,
                [CartItemInput(productId: limitedProduct.id!, quantity: 1)],
              )
              .then<Object?>((o) => o)
              .catchError((Object e) => e),
        ]);

        final successes = results.whereType<OrderView>().length;
        final failures = results.whereType<UnikartException>().length;
        expect(successes, 1);
        expect(failures, 1);

        final refreshed = await Product.db.findById(
          sessionBuilder.build(),
          limitedProduct.id!,
        );
        expect(refreshed!.stock, 0);
      });
    },
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
