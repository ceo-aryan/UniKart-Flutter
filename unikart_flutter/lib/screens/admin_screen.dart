import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({
    super.key,
    required this.appState,
    required this.onSignedOut,
  });

  final AppState appState;
  final VoidCallback onSignedOut;

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  AdminStats? _stats;
  List<UserInfo> _users = [];
  List<StoreSummary> _stores = [];
  List<OrderView> _orders = [];
  List<Location> _locations = [];
  bool _loading = true;
  String? _error;
  Timer? _refreshTimer;

  // Create-user form controllers
  final _uNameCtrl = TextEditingController();
  final _uEmailCtrl = TextEditingController();
  final _uPassCtrl = TextEditingController();
  final _uStoreNameCtrl = TextEditingController();
  final _uStoreLocCtrl = TextEditingController();
  UserRole _uRole = UserRole.storekeeper;

  // Add-location form controllers
  final _locNameCtrl = TextEditingController();
  LocationType _locType = LocationType.department;

  @override
  void initState() {
    super.initState();
    _loadAll();
    // Refresh only monitoring data (stats & orders); leave forms untouched.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _refreshMonitoring(),
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _uNameCtrl.dispose();
    _uEmailCtrl.dispose();
    _uPassCtrl.dispose();
    _uStoreNameCtrl.dispose();
    _uStoreLocCtrl.dispose();
    _locNameCtrl.dispose();
    super.dispose();
  }

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? UniKartColors.danger : UniKartColors.success,
      ),
    );
  }

  Future<void> _loadAll() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final stats = await client.admin.getStats();
      final users = await client.admin.listUsers();
      final stores = await client.admin.listStores();
      final orders = await client.admin.listOrders();
      final locations = await client.admin.listLocations();
      if (!mounted) return;
      setState(() {
        _stats = stats;
        _users = users;
        _stores = stores;
        _orders = orders;
        _locations = locations;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = friendlyError(e);
        _loading = false;
      });
    }
  }

  Future<void> _refreshMonitoring() async {
    try {
      final stats = await client.admin.getStats();
      final orders = await client.admin.listOrders();
      if (!mounted) return;
      setState(() {
        _stats = stats;
        _orders = orders;
      });
    } catch (_) {}
  }

  Future<bool> _confirm(String title, String content) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: UniKartColors.danger,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    return result == true;
  }

  Future<void> _createUser() async {
    try {
      await client.admin.createUser(
        _uNameCtrl.text,
        _uEmailCtrl.text,
        _uPassCtrl.text,
        _uRole,
        storeName: _uRole == UserRole.storekeeper ? _uStoreNameCtrl.text : null,
        storeLocation: _uRole == UserRole.storekeeper
            ? _uStoreLocCtrl.text
            : null,
      );
      _uNameCtrl.clear();
      _uEmailCtrl.clear();
      _uPassCtrl.clear();
      _uStoreNameCtrl.clear();
      _uStoreLocCtrl.clear();
      _showSnack('Account created');
      final users = await client.admin.listUsers();
      final stores = await client.admin.listStores();
      final stats = await client.admin.getStats();
      if (!mounted) return;
      setState(() {
        _users = users;
        _stores = stores;
        _stats = stats;
      });
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _deleteUser(UserInfo u) async {
    if (!await _confirm('Delete user?', 'Delete ${u.name} (${u.email})?')) {
      return;
    }
    try {
      await client.admin.deleteUser(u.id);
      _showSnack('User deleted');
      final users = await client.admin.listUsers();
      final stats = await client.admin.getStats();
      if (!mounted) return;
      setState(() {
        _users = users;
        _stats = stats;
      });
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _setStoreStatus(StoreSummary s, StoreStatus status) async {
    try {
      await client.admin.updateStoreStatus(s.id, status);
      final stores = await client.admin.listStores();
      final stats = await client.admin.getStats();
      if (!mounted) return;
      setState(() {
        _stores = stores;
        _stats = stats;
      });
      _showSnack('Store updated');
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _deleteStore(StoreSummary s) async {
    if (!await _confirm(
      'Delete store?',
      'Delete ${s.name} and all its products?',
    )) {
      return;
    }
    try {
      await client.admin.deleteStore(s.id);
      _showSnack('Store deleted');
      final stores = await client.admin.listStores();
      final stats = await client.admin.getStats();
      if (!mounted) return;
      setState(() {
        _stores = stores;
        _stats = stats;
      });
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _addLocation() async {
    try {
      await client.admin.addLocation(_locNameCtrl.text, _locType);
      _locNameCtrl.clear();
      _showSnack('Location added');
      final locations = await client.admin.listLocations();
      if (!mounted) return;
      setState(() => _locations = locations);
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _deleteLocation(Location loc) async {
    if (!await _confirm('Delete location?', 'Delete "${loc.name}"?')) return;
    try {
      await client.admin.deleteLocation(loc.id!);
      _showSnack('Location deleted');
      final locations = await client.admin.listLocations();
      if (!mounted) return;
      setState(() => _locations = locations);
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: UniKartAppBar(
          title: 'UniKart · Admin',
          gradient: UniKartColors.adminGradient,
          actions: [
            IconButton(
              onPressed: () async {
                await widget.appState.signOut();
                widget.onSignedOut();
              },
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
            ),
          ],
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: UniKartColors.danger),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _loadAll,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              )
            : Column(
                children: [
                  const Material(
                    color: Colors.white,
                    child: ResponsiveContainer(
                      maxWidth: 1120,
                      child: SizedBox(
                        width: double.infinity,
                        child: TabBar(
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          labelColor: UniKartColors.blue,
                          unselectedLabelColor: UniKartColors.textMuted,
                          indicatorColor: UniKartColors.blue,
                          tabs: [
                            Tab(text: 'Overview'),
                            Tab(text: 'Users'),
                            Tab(text: 'Stores'),
                            Tab(text: 'Orders'),
                            Tab(text: 'Locations'),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildOverviewTab(),
                        _buildUsersTab(),
                        _buildStoresTab(),
                        _buildOrdersTab(),
                        _buildLocationsTab(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildOverviewTab() {
    final s = _stats;
    if (s == null) return const SizedBox.shrink();
    final cards = [
      ('Customers', '${s.customers}', UniKartColors.blue),
      ('Delivery staff', '${s.deliveryStaff}', UniKartColors.success),
      ('Approved stores', '${s.approvedStores}', UniKartColors.navy),
      ('Suspended stores', '${s.pendingStores}', UniKartColors.warning),
      ('Total orders', '${s.totalOrders}', UniKartColors.blue),
      ('Active orders', '${s.activeOrders}', UniKartColors.warning),
      ('Delivered orders', '${s.deliveredOrders}', UniKartColors.success),
      ('Sales delivered', formatRupee(s.revenue), UniKartColors.success),
    ];

    return RefreshIndicator(
      onRefresh: _refreshMonitoring,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResponsiveContainer(
            maxWidth: 1120,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 580
                    ? 3
                    : 2;
                const spacing = 14.0;
                final itemWidth =
                    (constraints.maxWidth - spacing * (cols - 1)) / cols;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: cards.map((entry) {
                    final (label, value, color) = entry;
                    return SizedBox(
                      width: itemWidth,
                      height: 118,
                      child: UniKartCard(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              value,
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: color,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: UniKartColors.textMuted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsersTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ResponsiveContainer(
          maxWidth: 1000,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              UniKartCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Create a storekeeper or delivery account',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final nameField = TextField(
                          controller: _uNameCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Full name',
                          ),
                        );
                        final emailField = TextField(
                          controller: _uEmailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(labelText: 'Email'),
                        );
                        final passField = TextField(
                          controller: _uPassCtrl,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Password (6+ characters)',
                          ),
                        );
                        final roleField = DropdownButtonFormField<UserRole>(
                          initialValue: _uRole,
                          decoration: const InputDecoration(labelText: 'Role'),
                          items: const [
                            DropdownMenuItem(
                              value: UserRole.storekeeper,
                              child: Text('Storekeeper'),
                            ),
                            DropdownMenuItem(
                              value: UserRole.delivery,
                              child: Text('Delivery'),
                            ),
                          ],
                          onChanged: (v) => setState(
                            () => _uRole = v ?? UserRole.storekeeper,
                          ),
                        );
                        final createBtn = ElevatedButton(
                          onPressed: _createUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: UniKartColors.success,
                          ),
                          child: const Text('Create account'),
                        );
                        if (constraints.maxWidth >= 720) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(flex: 2, child: nameField),
                                  const SizedBox(width: 8),
                                  Expanded(flex: 2, child: emailField),
                                  const SizedBox(width: 8),
                                  Expanded(flex: 2, child: passField),
                                  const SizedBox(width: 8),
                                  Expanded(flex: 2, child: roleField),
                                ],
                              ),
                              if (_uRole == UserRole.storekeeper) ...[
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: _uStoreNameCtrl,
                                        decoration: const InputDecoration(
                                          labelText: 'Store name',
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: TextField(
                                        controller: _uStoreLocCtrl,
                                        decoration: const InputDecoration(
                                          labelText:
                                              'Store location (e.g. Near Library)',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              const SizedBox(height: 12),
                              Align(
                                alignment: Alignment.centerRight,
                                child: createBtn,
                              ),
                            ],
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            nameField,
                            const SizedBox(height: 8),
                            emailField,
                            const SizedBox(height: 8),
                            passField,
                            const SizedBox(height: 8),
                            roleField,
                            if (_uRole == UserRole.storekeeper) ...[
                              const SizedBox(height: 8),
                              TextField(
                                controller: _uStoreNameCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Store name',
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller: _uStoreLocCtrl,
                                decoration: const InputDecoration(
                                  labelText:
                                      'Store location (e.g. Near Library)',
                                ),
                              ),
                            ],
                            const SizedBox(height: 12),
                            createBtn,
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ..._users.map(
                (u) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: UniKartCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                u.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                u.email,
                                style: const TextStyle(
                                  color: UniKartColors.textMuted,
                                  fontSize: 12.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              StatusPill(
                                label: u.role.name,
                                color: _roleColor(u.role),
                              ),
                            ],
                          ),
                        ),
                        if (u.role != UserRole.admin)
                          IconButton(
                            onPressed: () => _deleteUser(u),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: UniKartColors.danger,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStoresTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ResponsiveContainer(
          maxWidth: 1000,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _stores.map((s) {
              final approved = s.status == StoreStatus.approved;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: UniKartCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              s.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          StatusPill(
                            label: approved ? 'Approved' : 'Suspended',
                            color: approved
                                ? UniKartColors.success
                                : UniKartColors.warning,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${s.location} · Owner: ${s.ownerName}',
                        style: const TextStyle(
                          color: UniKartColors.textMuted,
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${s.productCount} products · ${s.orderCount} orders',
                        style: const TextStyle(fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton(
                            onPressed: () => _setStoreStatus(
                              s,
                              approved
                                  ? StoreStatus.pending
                                  : StoreStatus.approved,
                            ),
                            child: Text(approved ? 'Suspend' : 'Approve'),
                          ),
                          OutlinedButton(
                            onPressed: () => _deleteStore(s),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: UniKartColors.danger,
                              side: const BorderSide(
                                color: UniKartColors.danger,
                              ),
                            ),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersTab() {
    return RefreshIndicator(
      onRefresh: _refreshMonitoring,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResponsiveContainer(
            maxWidth: 1000,
            child: _orders.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      'No orders yet.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: UniKartColors.textMuted),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _orders.map((o) {
                      final meta = orderStatusMeta(o.status);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: UniKartCard(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Order #${o.id} · ${formatRupee(o.total)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  StatusPill(
                                    label: meta.label,
                                    color: meta.color,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${o.customerName} → ${o.storeName}',
                                style: const TextStyle(fontSize: 13),
                              ),
                              Text(
                                'Deliver to: ${o.locationName} · Delivery: ${o.deliveryName ?? '-'}',
                                style: const TextStyle(
                                  color: UniKartColors.textMuted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ResponsiveContainer(
          maxWidth: 1000,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              UniKartCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Add a delivery location',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final nameField = TextField(
                          controller: _locNameCtrl,
                          decoration: const InputDecoration(
                            labelText: 'e.g. ECE Department - Room 102',
                          ),
                        );
                        final typeField = DropdownButtonFormField<LocationType>(
                          initialValue: _locType,
                          decoration: const InputDecoration(labelText: 'Type'),
                          items: LocationType.values
                              .map(
                                (t) => DropdownMenuItem(
                                  value: t,
                                  child: Text(locationTypeLabel(t)),
                                ),
                              )
                              .toList(),
                          onChanged: (v) => setState(
                            () => _locType = v ?? LocationType.department,
                          ),
                        );
                        final addBtn = ElevatedButton(
                          onPressed: _addLocation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: UniKartColors.success,
                          ),
                          child: const Text('Add location'),
                        );
                        if (constraints.maxWidth >= 680) {
                          return Row(
                            children: [
                              Expanded(flex: 3, child: nameField),
                              const SizedBox(width: 8),
                              Expanded(flex: 2, child: typeField),
                              const SizedBox(width: 8),
                              SizedBox(height: 48, child: addBtn),
                            ],
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            nameField,
                            const SizedBox(height: 8),
                            typeField,
                            const SizedBox(height: 12),
                            addBtn,
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ..._locations.map(
                (loc) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: UniKartCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                loc.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              StatusPill(
                                label: loc.type.name,
                                color: UniKartColors.textMuted,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => _deleteLocation(loc),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: UniKartColors.danger,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _roleColor(UserRole role) {
    return switch (role) {
      UserRole.admin => UniKartColors.danger,
      UserRole.customer => UniKartColors.blue,
      UserRole.storekeeper => UniKartColors.navy,
      UserRole.delivery => UniKartColors.success,
    };
  }
}
