import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

/// Maps a UniKart [UserRole] to Serverpod auth [Scope]s.
Set<Scope> scopesForRole(UserRole role) {
  return switch (role) {
    UserRole.admin => {Scope.admin},
    _ => const {},
  };
}

/// Derives a reasonable display name from an email address when none is stored.
String displayNameFromEmail(String email) {
  final local = email.split('@').first.trim();
  if (local.isEmpty) return 'Customer';
  final cleaned = local.replaceAll(RegExp(r'[._-]+'), ' ').trim();
  if (cleaned.isEmpty) return 'Customer';
  return cleaned
      .split(RegExp(r'\s+'))
      .map(
        (part) => part.isEmpty
            ? part
            : '${part[0].toUpperCase()}${part.substring(1)}',
      )
      .join(' ');
}

/// Creates a Serverpod auth user, email+password credential, core profile,
/// and UniKart [AppUser] row inside [transaction].
Future<AppUser> createUniKartAccount(
  Session session, {
  required String name,
  required String email,
  required String password,
  required UserRole role,
  Transaction? transaction,
}) async {
  final cleanName = name.trim();
  final cleanEmail = email.trim().toLowerCase();

  final authUser = await AuthServices.instance.authUsers.create(
    session,
    scopes: scopesForRole(role),
    transaction: transaction,
  );

  await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
    session,
    authUserId: authUser.id,
    email: cleanEmail,
    password: password,
    transaction: transaction,
  );

  await AuthServices.instance.userProfiles.createUserProfile(
    session,
    authUser.id,
    UserProfileData(
      fullName: cleanName,
      email: cleanEmail,
    ),
    transaction: transaction,
  );

  return AppUser.db.insertRow(
    session,
    AppUser(
      authUserId: authUser.id,
      name: cleanName,
      email: cleanEmail,
      role: role,
    ),
    transaction: transaction,
  );
}

/// Ensures a UniKart [AppUser] row exists for a newly registered email user.
Future<AppUser> ensureCustomerProfile(
  Session session, {
  required UuidValue authUserId,
  required String email,
  String? name,
  Transaction? transaction,
}) async {
  final existing = await AppUser.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
    transaction: transaction,
  );
  if (existing != null) return existing;

  final cleanEmail = email.trim().toLowerCase();
  final resolvedName = (name != null && name.trim().isNotEmpty)
      ? name.trim()
      : displayNameFromEmail(cleanEmail);

  return AppUser.db.insertRow(
    session,
    AppUser(
      authUserId: authUserId,
      name: resolvedName,
      email: cleanEmail,
      role: UserRole.customer,
    ),
    transaction: transaction,
  );
}

/// Returns the signed-in user's UniKart profile, or throws [UnikartException].
///
/// Always checks authentication and role on the server.
Future<AppUser> requireCurrentUser(
  Session session, {
  Set<UserRole>? roles,
}) async {
  final authUserId = session.authenticated?.authUserId;
  if (authUserId == null) {
    throw UnikartException(message: 'Please log in first', code: 401);
  }

  var profile = await AppUser.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );

  if (profile == null) {
    // Fallback for users created via Serverpod's email registration flow.
    final coreProfile = await AuthServices.instance.userProfiles
        .maybeFindUserProfileByUserId(session, authUserId);
    final email = coreProfile?.email;
    if (email == null || email.isEmpty) {
      throw UnikartException(message: 'Please log in first', code: 401);
    }
    profile = await ensureCustomerProfile(
      session,
      authUserId: authUserId,
      email: email,
      name: coreProfile?.fullName,
    );
  }

  if (roles != null && !roles.contains(profile.role)) {
    throw UnikartException(
      message: 'You are not allowed to do this',
      code: 403,
    );
  }

  return profile;
}
