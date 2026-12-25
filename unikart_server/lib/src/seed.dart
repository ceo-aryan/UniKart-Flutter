import 'package:serverpod/serverpod.dart';

import 'auth/auth_helpers.dart';
import 'generated/protocol.dart';

/// Seeds demo accounts, stores, products, and campus locations on an empty DB.
///
/// Uses `demoPassword` (for non-admin demo accounts) and `adminPassword`
/// (for the admin account) from Serverpod's password/secret configuration.
/// Never hardcodes or logs secret values.
Future<void> seedDemoData(Serverpod pod) async {
  await pod.withSession((session) async {
    await seedDemoDataWithSession(
      session,
      demoPassword: pod.getPassword('demoPassword'),
      adminPassword: pod.getPassword('adminPassword'),
    );
  });
}

/// Testable core seeding routine. Only inserts demo data when `users` is empty.
Future<bool> seedDemoDataWithSession(
  Session session, {
  required String? demoPassword,
  required String? adminPassword,
}) async {
  final existingUsers = await AppUser.db.count(session);
  if (existingUsers > 0) {
    return false;
  }

  if (demoPassword == null ||
      demoPassword.trim().isEmpty ||
      adminPassword == null ||
      adminPassword.trim().isEmpty) {
    session.log(
      'Skipping demo data seed: set both "demoPassword" and "adminPassword" '
      'in config/passwords.yaml (local) or Serverpod Cloud passwords.',
      level: LogLevel.warning,
    );
    return false;
  }

  await session.db.transaction((tx) async {
    await createUniKartAccount(
      session,
      name: 'Admin',
      email: 'admin@unikart.com',
      password: adminPassword,
      role: UserRole.admin,
      transaction: tx,
    );
    await createUniKartAccount(
      session,
      name: 'Demo Student',
      email: 'student@unikart.com',
      password: demoPassword,
      role: UserRole.customer,
      transaction: tx,
    );
    await createUniKartAccount(
      session,
      name: 'Delivery Boy',
      email: 'delivery@unikart.com',
      password: demoPassword,
      role: UserRole.delivery,
      transaction: tx,
    );
    final shop1 = await createUniKartAccount(
      session,
      name: 'Stationery Owner',
      email: 'shop1@unikart.com',
      password: demoPassword,
      role: UserRole.storekeeper,
      transaction: tx,
    );
    final shop2 = await createUniKartAccount(
      session,
      name: 'Print Shop Owner',
      email: 'shop2@unikart.com',
      password: demoPassword,
      role: UserRole.storekeeper,
      transaction: tx,
    );

    final store1 = await Store.db.insertRow(
      session,
      Store(
        name: 'Campus Stationery',
        location: 'Near Main Gate',
        ownerId: shop1.id!,
        status: StoreStatus.approved,
      ),
      transaction: tx,
    );
    final store2 = await Store.db.insertRow(
      session,
      Store(
        name: 'Print & Copy Centre',
        location: 'Library Block',
        ownerId: shop2.id!,
        status: StoreStatus.approved,
      ),
      transaction: tx,
    );

    await Product.db.insert(
      session,
      [
        Product(
          storeId: store1.id!,
          name: 'A4 Notebook (200 pages)',
          category: 'Notebooks',
          price: 60,
          stock: 50,
        ),
        Product(
          storeId: store1.id!,
          name: 'Blue Gel Pen (pack of 5)',
          category: 'Pens',
          price: 50,
          stock: 80,
        ),
        Product(
          storeId: store1.id!,
          name: 'Geometry Box',
          category: 'Stationery',
          price: 120,
          stock: 20,
        ),
        Product(
          storeId: store1.id!,
          name: 'Lab Record File',
          category: 'Files',
          price: 45,
          stock: 40,
        ),
        Product(
          storeId: store2.id!,
          name: 'Black & White Printout (per page)',
          category: 'Printing',
          price: 2,
          stock: 500,
        ),
        Product(
          storeId: store2.id!,
          name: 'Colour Printout (per page)',
          category: 'Printing',
          price: 10,
          stock: 200,
        ),
        Product(
          storeId: store2.id!,
          name: 'Spiral Binding',
          category: 'Printing',
          price: 40,
          stock: 30,
        ),
      ],
      transaction: tx,
    );

    await Location.db.insert(
      session,
      [
        Location(
          name: 'CSE Department - Room 305',
          type: LocationType.department,
        ),
        Location(
          name: 'CSE Department - Room 306',
          type: LocationType.department,
        ),
        Location(
          name: 'Main Block - Classroom 101',
          type: LocationType.classroom,
        ),
        Location(
          name: 'Main Block - Classroom 204',
          type: LocationType.classroom,
        ),
        Location(
          name: 'Hostel A - Room 214',
          type: LocationType.hostel,
        ),
        Location(
          name: 'Hostel B - Room 110',
          type: LocationType.hostel,
        ),
        Location(
          name: 'Library Entrance',
          type: LocationType.other,
        ),
      ],
      transaction: tx,
    );
  });

  session.log('Database seeded with UniKart demo data');
  return true;
}
