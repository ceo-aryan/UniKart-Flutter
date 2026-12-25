// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.appState,
    required this.onBrowseStores,
    required this.onOpenOrders,
    required this.onOpenLogin,
    required this.onOpenRegister,
    required this.onOpenRoleDashboard,
  });

  final AppState appState;
  final VoidCallback onBrowseStores;
  final VoidCallback onOpenOrders;
  final VoidCallback onOpenLogin;
  final VoidCallback onOpenRegister;
  final ValueChanged<UserRole> onOpenRoleDashboard;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final user = appState.currentUser;
        return Scaffold(
          backgroundColor: UniKartColors.background,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Hero banner
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Container(
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x260D1F4C),
                                blurRadius: 24,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/images/unikart-banner.jpeg',
                            fit: BoxFit.cover,
                            semanticLabel:
                                'UniKart - On-campus store-to-door delivery platform',
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Action buttons
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                    child: Column(
                      children: [
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 12,
                          runSpacing: 12,
                          children: _buildActions(context, user),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          user != null
                              ? 'Welcome back, ${user.name}!'
                              : 'No account needed to look around. Log in only when you want to order.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: UniKartColors.textMuted,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // How it works
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 28,
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'How it works',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: UniKartColors.navy,
                          ),
                        ),
                        const SizedBox(height: 20),
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 18,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.05,
                          children: const [
                            _StepTile(
                              emoji: '🏪',
                              bg: UniKartColors.softBlue,
                              title: '1. Pick a store',
                              description:
                                  'Browse campus shops and search their products.',
                            ),
                            _StepTile(
                              emoji: '🛒',
                              bg: UniKartColors.softGreen,
                              title: '2. Add to cart',
                              description:
                                  'Choose items, then select your campus location.',
                            ),
                            _StepTile(
                              emoji: '📦',
                              bg: UniKartColors.softPurple,
                              title: '3. Store prepares',
                              description:
                                  'The shop accepts your order and packs it.',
                            ),
                            _StepTile(
                              emoji: '🛵',
                              bg: UniKartColors.softOrange,
                              title: '4. Delivered to you',
                              description:
                                  'Pay cash on delivery at your classroom or hostel.',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Four roles
                  Container(
                    color: UniKartColors.rolesBg,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 28,
                    ),
                    child: const Column(
                      children: [
                        Text(
                          'One platform, four roles',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: UniKartColors.navy,
                          ),
                        ),
                        SizedBox(height: 18),
                        _RoleCard(
                          title: '🎓 Students & teachers',
                          description:
                              'Order stationery, files and printouts without leaving class or hostel.',
                        ),
                        SizedBox(height: 12),
                        _RoleCard(
                          title: '🏪 Storekeepers',
                          description:
                              'Receive orders, update status and manage stock in one dashboard.',
                        ),
                        SizedBox(height: 12),
                        _RoleCard(
                          title: '🛵 Delivery staff',
                          description:
                              'See ready orders, pick them up and deliver to the exact location.',
                        ),
                        SizedBox(height: 12),
                        _RoleCard(
                          title: '🛠️ Admins',
                          description:
                              'Manage stores, users and locations, and monitor all orders.',
                        ),
                      ],
                    ),
                  ),

                  // Footer
                  Container(
                    color: UniKartColors.navy,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    alignment: Alignment.center,
                    child: const Text(
                      '🛒 UniKart · Shop Easy. Study Better.',
                      style: TextStyle(
                        color: Color(0xFFCBD5E1),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _buildActions(BuildContext context, UserInfo? user) {
    if (appState.loadingUser) {
      return const [
        Padding(
          padding: EdgeInsets.all(12),
          child: CircularProgressIndicator(),
        ),
      ];
    }

    if (user == null) {
      return [
        SizedBox(
          width: 260,
          child: ElevatedButton(
            onPressed: onBrowseStores,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('🏪 Browse stores & products'),
          ),
        ),
        SizedBox(
          width: 220,
          child: OutlinedButton(
            onPressed: onOpenLogin,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Login'),
          ),
        ),
        SizedBox(
          width: 220,
          child: OutlinedButton(
            onPressed: onOpenRegister,
            style: OutlinedButton.styleFrom(
              foregroundColor: UniKartColors.textMuted,
              side: const BorderSide(color: UniKartColors.border),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Create account'),
          ),
        ),
      ];
    }

    if (user.role == UserRole.customer) {
      return [
        SizedBox(
          width: 260,
          child: ElevatedButton(
            onPressed: onBrowseStores,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('🏪 Browse stores & products'),
          ),
        ),
        SizedBox(
          width: 220,
          child: OutlinedButton(
            onPressed: onOpenOrders,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('My orders'),
          ),
        ),
        SizedBox(
          width: 220,
          child: OutlinedButton(
            onPressed: () async => appState.signOut(),
            style: OutlinedButton.styleFrom(
              foregroundColor: UniKartColors.textMuted,
              side: const BorderSide(color: UniKartColors.border),
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Logout'),
          ),
        ),
      ];
    }

    return [
      SizedBox(
        width: 240,
        child: ElevatedButton(
          onPressed: () => onOpenRoleDashboard(user.role),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text('Go to my dashboard'),
        ),
      ),
      SizedBox(
        width: 220,
        child: OutlinedButton(
          onPressed: () async => appState.signOut(),
          style: OutlinedButton.styleFrom(
            foregroundColor: UniKartColors.textMuted,
            side: const BorderSide(color: UniKartColors.border),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text('Logout'),
        ),
      ),
    ];
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.emoji,
    required this.bg,
    required this.title,
    required this.description,
  });

  final String emoji;
  final Color bg;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(emoji, style: const TextStyle(fontSize: 28)),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(color: UniKartColors.textMuted, fontSize: 12),
        ),
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return UniKartCard(
      borderTopColor: UniKartColors.blue,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: UniKartColors.textMuted,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
