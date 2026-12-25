import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';
import 'package:unikart_server/src/generated/protocol.dart';
import 'package:unikart_server/src/seed.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given an empty database', (sessionBuilder, endpoints) {
    setUpAll(() {
      AuthServices.set(
        tokenManagerBuilders: [JwtConfigFromPasswords()],
        identityProviderBuilders: [
          ServerpodCloudEmailIdpConfig(appDisplayName: 'unikart'),
        ],
      );
    });
    test('when passwords are missing then seeding is skipped safely', () async {
      final session = sessionBuilder.build();
      final seeded = await seedDemoDataWithSession(
        session,
        demoPassword: null,
        adminPassword: null,
      );
      expect(seeded, isFalse);
      expect(await AppUser.db.count(session), 0);
    });

    test(
      'when passwords are provided then demo data is seeded once and is idempotent',
      () async {
        final session = sessionBuilder.build();
        final first = await seedDemoDataWithSession(
          session,
          demoPassword: 'test-demo-value',
          adminPassword: 'test-admin-value',
        );
        expect(first, isTrue);

        expect(await AppUser.db.count(session), 5);
        expect(await Store.db.count(session), 2);
        expect(await Product.db.count(session), 7);
        expect(await Location.db.count(session), 7);

        // Second run must be a no-op.
        final second = await seedDemoDataWithSession(
          session,
          demoPassword: 'test-demo-value',
          adminPassword: 'test-admin-value',
        );
        expect(second, isFalse);
        expect(await AppUser.db.count(session), 5);
      },
    );
  });
}
