// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import 'client.dart';
import 'screens/auth_screen.dart';
import 'screens/customer_screen.dart';
import 'screens/home_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/role_placeholder_screen.dart';
import 'state/app_state.dart';
import 'theme/unikart_theme.dart';

enum _AppRoute {
  home,
  login,
  register,
  customer,
  orders,
  storekeeper,
  delivery,
  admin,
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const UniKartApp());
}

class UniKartApp extends StatefulWidget {
  const UniKartApp({super.key});

  @override
  State<UniKartApp> createState() => _UniKartAppState();
}

class _UniKartAppState extends State<UniKartApp> {
  late final AppState _appState;
  _AppRoute _route = _AppRoute.home;

  @override
  void initState() {
    super.initState();
    _appState = AppState();
    _appState.refreshUser();
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  void _go(_AppRoute route) {
    setState(() => _route = route);
  }

  void _routeForRole(UserRole role) {
    switch (role) {
      case UserRole.customer:
        _go(_AppRoute.customer);
      case UserRole.storekeeper:
        _go(_AppRoute.storekeeper);
      case UserRole.delivery:
        _go(_AppRoute.delivery);
      case UserRole.admin:
        _go(_AppRoute.admin);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniKart',
      debugShowCheckedModeBanner: false,
      theme: buildUniKartTheme(),
      home: switch (_route) {
        _AppRoute.home => HomeScreen(
          appState: _appState,
          onBrowseStores: () => _go(_AppRoute.customer),
          onOpenOrders: () => _go(_AppRoute.orders),
          onOpenLogin: () => _go(_AppRoute.login),
          onOpenRegister: () => _go(_AppRoute.register),
          onOpenRoleDashboard: _routeForRole,
        ),
        _AppRoute.login => AuthScreen(
          appState: _appState,
          startRegister: false,
          onBackHome: () => _go(_AppRoute.home),
          onBrowseStores: () => _go(_AppRoute.customer),
          onAuthenticatedRole: (info) => _routeForRole(info.role),
        ),
        _AppRoute.register => AuthScreen(
          appState: _appState,
          startRegister: true,
          onBackHome: () => _go(_AppRoute.home),
          onBrowseStores: () => _go(_AppRoute.customer),
          onAuthenticatedRole: (info) => _routeForRole(info.role),
        ),
        _AppRoute.customer => CustomerScreen(
          appState: _appState,
          onGoHome: () => _go(_AppRoute.home),
          onOpenOrders: () => _go(_AppRoute.orders),
          onOpenLogin: () => _go(_AppRoute.login),
          onOpenRegister: () => _go(_AppRoute.register),
        ),
        _AppRoute.orders => OrdersScreen(
          appState: _appState,
          onOpenShop: () => _go(_AppRoute.customer),
          onSignedOut: () => _go(_AppRoute.home),
        ),
        _AppRoute.storekeeper => RolePlaceholderScreen(
          appState: _appState,
          role: UserRole.storekeeper,
          onSignedOut: () => _go(_AppRoute.home),
        ),
        _AppRoute.delivery => RolePlaceholderScreen(
          appState: _appState,
          role: UserRole.delivery,
          onSignedOut: () => _go(_AppRoute.home),
        ),
        _AppRoute.admin => RolePlaceholderScreen(
          appState: _appState,
          role: UserRole.admin,
          onSignedOut: () => _go(_AppRoute.home),
        ),
      },
    );
  }
}
