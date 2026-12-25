// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:unikart_client/unikart_client.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

const _activeStatuses = {
  OrderStatus.placed,
  OrderStatus.accepted,
  OrderStatus.ready,
  OrderStatus.outForDelivery,
};

class StoreScreen extends StatefulWidget {
  const StoreScreen({
    super.key,
    required this.appState,
    required this.onSignedOut,
  });

  final AppState appState;
  final VoidCallback onSignedOut;

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  Store? _store;
  List<OrderView> _orders = [];
  List<Product> _products = [];
  bool _loading = true;
  String? _error;
  Timer? _refreshTimer;

  final _newNameCtrl = TextEditingController();
  final _newCatCtrl = TextEditingController();
  final _newPriceCtrl = TextEditingController();
  final _newStockCtrl = TextEditingController();
  final Map<int, TextEditingController> _priceCtrls = {};
  final Map<int, TextEditingController> _stockCtrls = {};

  @override
  void initState() {
    super.initState();
    _loadInitial();
    // Refresh orders only every 10s so product edit inputs are not overwritten.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _loadOrders(silent: true),
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _newNameCtrl.dispose();
    _newCatCtrl.dispose();
    _newPriceCtrl.dispose();
    _newStockCtrl.dispose();
    for (final c in _priceCtrls.values) {
      c.dispose();
    }
    for (final c in _stockCtrls.values) {
      c.dispose();
    }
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

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final store = await client.store.myStore();
      final orders = await client.store.getOrders();
      final products = await client.store.getProducts();
      if (!mounted) return;
      _syncProductControllers(products);
      setState(() {
        _store = store;
        _orders = orders;
        _products = products;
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

  Future<void> _loadOrders({bool silent = false}) async {
    try {
      final orders = await client.store.getOrders();
      if (!mounted) return;
      setState(() => _orders = orders);
    } catch (e) {
      if (!silent) _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _loadProducts() async {
    try {
      final products = await client.store.getProducts();
      if (!mounted) return;
      _syncProductControllers(products);
      setState(() => _products = products);
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  void _syncProductControllers(List<Product> products) {
    final ids = products.map((p) => p.id!).toSet();
    _priceCtrls.removeWhere((id, c) {
      if (!ids.contains(id)) {
        c.dispose();
        return true;
      }
      return false;
    });
    _stockCtrls.removeWhere((id, c) {
      if (!ids.contains(id)) {
        c.dispose();
        return true;
      }
      return false;
    });
    for (final p in products) {
      final priceText = p.price == p.price.roundToDouble()
          ? p.price.toInt().toString()
          : p.price.toString();
      _priceCtrls.putIfAbsent(p.id!, () => TextEditingController()).text =
          priceText;
      _stockCtrls.putIfAbsent(p.id!, () => TextEditingController()).text = p
          .stock
          .toString();
    }
  }

  Future<void> _updateOrderStatus(OrderView order, OrderStatus status) async {
    if (status == OrderStatus.rejected) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Reject order?'),
          content: const Text(
            'Reject this order? The stock will be returned automatically.',
          ),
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
              child: const Text('Reject'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
    }

    try {
      await client.store.updateOrderStatus(order.id, status);
      await _loadOrders();
      if (status == OrderStatus.rejected) {
        await _loadProducts();
      }
      _showSnack('Order #${order.id} updated');
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _addProduct() async {
    final name = _newNameCtrl.text.trim();
    final category = _newCatCtrl.text.trim();
    final price = double.tryParse(_newPriceCtrl.text.trim());
    final stock = int.tryParse(_newStockCtrl.text.trim());
    if (name.isEmpty || category.isEmpty || price == null || stock == null) {
      _showSnack('Fill in name, category, price, and stock', isError: true);
      return;
    }

    try {
      await client.store.addProduct(name, category, price, stock);
      _newNameCtrl.clear();
      _newCatCtrl.clear();
      _newPriceCtrl.clear();
      _newStockCtrl.clear();
      _showSnack('Product added');
      await _loadProducts();
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  Future<void> _saveProduct(Product product) async {
    final price = double.tryParse(_priceCtrls[product.id!]?.text.trim() ?? '');
    final stock = int.tryParse(_stockCtrls[product.id!]?.text.trim() ?? '');
    if (price == null || stock == null) {
      _showSnack('Enter a valid price and stock', isError: true);
      return;
    }

    try {
      await client.store.updateProduct(product.id!, price, stock);
      _showSnack('Product updated');
      await _loadProducts();
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: UniKartAppBar(
          title: 'UniKart · ${_store?.name ?? 'Store'}',
          gradient: UniKartColors.storeGradient,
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
                        onPressed: _loadInitial,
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
                      maxWidth: 960,
                      child: TabBar(
                        labelColor: UniKartColors.blue,
                        unselectedLabelColor: UniKartColors.textMuted,
                        indicatorColor: UniKartColors.blue,
                        tabs: [
                          Tab(text: 'Active'),
                          Tab(text: 'History'),
                          Tab(text: 'Products'),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildOrdersList(activeOnly: true),
                        _buildOrdersList(activeOnly: false),
                        _buildProductsTab(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildOrdersList({required bool activeOnly}) {
    final list = _orders
        .where(
          (o) => activeOnly
              ? _activeStatuses.contains(o.status)
              : !_activeStatuses.contains(o.status),
        )
        .toList();

    return RefreshIndicator(
      onRefresh: () => _loadOrders(),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResponsiveContainer(
            maxWidth: 960,
            child: list.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      activeOnly
                          ? 'No active orders right now.'
                          : 'No past orders yet.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: UniKartColors.textMuted),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: list.map(_buildOrderCard).toList(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(OrderView o) {
    final meta = orderStatusMeta(o.status);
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
                    'Order #${o.id} · ${o.customerName}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                StatusPill(label: meta.label, color: meta.color),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${formatTimestamp(o.createdAt)} · Deliver to: ${o.locationName}',
              style: const TextStyle(
                color: UniKartColors.textMuted,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 10),
            ...o.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text('${item.name} × ${item.quantity}'),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  formatRupee(o.total),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: UniKartColors.navy,
                  ),
                ),
                if (o.status == OrderStatus.placed)
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: () =>
                            _updateOrderStatus(o, OrderStatus.rejected),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: UniKartColors.danger,
                          side: const BorderSide(color: UniKartColors.danger),
                        ),
                        child: const Text('Reject'),
                      ),
                      ElevatedButton(
                        onPressed: () =>
                            _updateOrderStatus(o, OrderStatus.accepted),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: UniKartColors.success,
                        ),
                        child: const Text('Accept'),
                      ),
                    ],
                  )
                else if (o.status == OrderStatus.accepted)
                  ElevatedButton(
                    onPressed: () => _updateOrderStatus(o, OrderStatus.ready),
                    child: const Text('Mark as ready'),
                  )
                else if (o.status == OrderStatus.ready ||
                    o.status == OrderStatus.outForDelivery)
                  const Text(
                    'Waiting for delivery person',
                    style: TextStyle(
                      color: UniKartColors.textMuted,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsTab() {
    return RefreshIndicator(
      onRefresh: _loadProducts,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResponsiveContainer(
            maxWidth: 960,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UniKartCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Add a new product',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final nameField = TextField(
                            controller: _newNameCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Product name',
                            ),
                          );
                          final catField = TextField(
                            controller: _newCatCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Category',
                            ),
                          );
                          final priceField = TextField(
                            controller: _newPriceCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Price (₹)',
                            ),
                          );
                          final stockField = TextField(
                            controller: _newStockCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Stock',
                            ),
                          );
                          final addBtn = ElevatedButton(
                            onPressed: _addProduct,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: UniKartColors.success,
                            ),
                            child: const Text('Add'),
                          );
                          if (constraints.maxWidth >= 700) {
                            return Row(
                              children: [
                                Expanded(flex: 3, child: nameField),
                                const SizedBox(width: 8),
                                Expanded(flex: 2, child: catField),
                                const SizedBox(width: 8),
                                Expanded(flex: 1, child: priceField),
                                const SizedBox(width: 8),
                                Expanded(flex: 1, child: stockField),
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
                              catField,
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(child: priceField),
                                  const SizedBox(width: 8),
                                  Expanded(child: stockField),
                                ],
                              ),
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
                ..._products.map(
                  (p) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: UniKartCard(
                      padding: const EdgeInsets.all(14),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final priceField = TextField(
                            controller: _priceCtrls[p.id!],
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Price (₹)',
                            ),
                          );
                          final stockField = TextField(
                            controller: _stockCtrls[p.id!],
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Stock',
                            ),
                          );
                          final saveBtn = OutlinedButton(
                            onPressed: () => _saveProduct(p),
                            child: const Text('Save'),
                          );
                          if (constraints.maxWidth >= 660) {
                            return Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      StatusPill(
                                        label: p.category,
                                        color: UniKartColors.textMuted,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                SizedBox(width: 120, child: priceField),
                                const SizedBox(width: 8),
                                SizedBox(width: 120, child: stockField),
                                const SizedBox(width: 10),
                                saveBtn,
                              ],
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              StatusPill(
                                label: p.category,
                                color: UniKartColors.textMuted,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(child: priceField),
                                  const SizedBox(width: 8),
                                  Expanded(child: stockField),
                                  const SizedBox(width: 8),
                                  saveBtn,
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
