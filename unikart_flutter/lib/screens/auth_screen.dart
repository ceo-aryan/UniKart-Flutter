// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:unikart_client/unikart_client.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    super.key,
    required this.appState,
    required this.startRegister,
    required this.onBackHome,
    required this.onBrowseStores,
    required this.onAuthenticatedRole,
  });

  final AppState appState;
  final bool startRegister;
  final VoidCallback onBackHome;
  final VoidCallback onBrowseStores;
  final ValueChanged<UserInfo> onAuthenticatedRole;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  String? _errorText;
  bool _handlingAuth = false;

  Future<void> _onAuthenticated() async {
    if (_handlingAuth) return;
    _handlingAuth = true;
    try {
      final info = await widget.appState.refreshUser();
      if (!mounted) return;
      if (info != null) {
        widget.onAuthenticatedRole(info);
      } else {
        setState(() {
          _errorText = 'Could not load your account profile. Please try again.';
        });
      }
    } finally {
      _handlingAuth = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFDBE8FF),
              UniKartColors.background,
              Color(0xFFE6DCFF),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1F0F172A),
                        blurRadius: 40,
                        offset: Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: widget.onBackHome,
                          style: TextButton.styleFrom(
                            foregroundColor: UniKartColors.textMuted,
                            padding: EdgeInsets.zero,
                          ),
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: const Text('Back to home'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          widget.startRegister ? '🎓' : '🛒',
                          style: const TextStyle(fontSize: 40),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.startRegister
                            ? 'Create your account'
                            : 'Welcome back',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: UniKartColors.navy,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.startRegister
                            ? 'Join UniKart and shop from your campus stores'
                            : 'Log in to your UniKart account',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: UniKartColors.textMuted,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_errorText != null) ...[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: UniKartColors.danger.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            _errorText!,
                            style: const TextStyle(
                              color: UniKartColors.danger,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      EmailSignInWidget(
                        client: client,
                        startScreen: widget.startRegister
                            ? EmailFlowScreen.startRegistration
                            : EmailFlowScreen.login,
                        onAuthenticated: _onAuthenticated,
                        onError: (error) {
                          if (!mounted) return;
                          setState(() => _errorText = friendlyError(error));
                        },
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: TextButton(
                          onPressed: widget.onBrowseStores,
                          style: TextButton.styleFrom(
                            foregroundColor: UniKartColors.textMuted,
                          ),
                          child: const Text('Just looking? Browse stores →'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
