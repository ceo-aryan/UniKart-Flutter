import 'package:serverpod/serverpod.dart';

import '../auth/auth_helpers.dart';
import '../generated/protocol.dart';

/// Endpoints for reading and updating the signed-in user's UniKart profile.
class AuthInfoEndpoint extends Endpoint {
  /// Returns the currently authenticated user's profile and role.
  Future<UserInfo> me(Session session) async {
    final user = await requireCurrentUser(session);
    return UserInfo(
      id: user.id!,
      name: user.name,
      email: user.email,
      role: user.role,
    );
  }

  /// Updates the signed-in user's display name (2 to 60 characters).
  Future<UserInfo> updateMyName(Session session, String name) async {
    final user = await requireCurrentUser(session);
    final cleanName = name.trim();
    if (cleanName.length < 2 || cleanName.length > 60) {
      throw UnikartException(
        message: 'Please enter your full name (2 to 60 characters)',
        code: 400,
      );
    }

    final updated = await AppUser.db.updateRow(
      session,
      user.copyWith(name: cleanName),
    );
    return UserInfo(
      id: updated.id!,
      name: updated.name,
      email: updated.email,
      role: updated.role,
    );
  }
}
