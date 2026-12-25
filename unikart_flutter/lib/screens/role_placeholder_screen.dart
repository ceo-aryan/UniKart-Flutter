// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

/// Temporary dashboard shown until Phases 4–6 implement each role screen.
class RolePlaceholderScreen extends StatelessWidget {
  const RolePlaceholderScreen({
    super.key,
    required this.appState,
    required this.role,
    required this.onSignedOut,
  });

  final AppState appState;
  final UserRole role;
  final VoidCallback onSignedOut;

  @override
  Widget build(BuildContext context) {
    final (title, gradient, phaseNote) = switch (role) {
      UserRole.storekeeper => (
        'UniKart · Store',
        UniKartColors.storeGradient,
        'Storekeeper dashboard will be added in Phase 4.',
      ),
      UserRole.delivery => (
        'UniKart · Delivery',
        UniKartColors.deliveryGradient,
        'Delivery dashboard will be added in Phase 5.',
      ),
      UserRole.admin => (
        'UniKart · Admin',
        UniKartColors.adminGradient,
        'Admin panel will be added in Phase 6.',
      ),
      UserRole.customer => (
        'UniKart',
        UniKartColors.customerGradient,
        'Customer shop.',
      ),
    };

    return Scaffold(
      appBar: UniKartAppBar(
        title: title,
        gradient: gradient,
        actions: [
          IconButton(
            onPressed: () async {
              await appState.signOut();
              onSignedOut();
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: UniKartCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Signed in as ${appState.currentUser?.name ?? ""}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  phaseNote,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: UniKartColors.textMuted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
