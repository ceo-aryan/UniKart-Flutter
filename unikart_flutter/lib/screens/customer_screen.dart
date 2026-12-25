import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

class CustomerScreen extends StatefulWidget {
  const CustomerScreen({
    super.key,
    required this.appState,
    required this.onGoHome,
    required this.onOpenOrders,
    required this.onOpenLogin,
    required this.onOpenRegister,
  });

  final AppState appState;
  final VoidCallback onGoHome;
  final VoidCallback onOpenOrders;
  final VoidCallback onOpenLogin;
  final VoidCallback onOpenRegister;

  @override
  State<CustomerScreen> createState() => _CustomerScreenState();
}

class _CustomerScreenState extends State<CustomerScreen> {
  List<Store> _stores = [];
  bool _loadingStores = true;
  String? _storeError;

  Store? _selectedStore;
  List<Product> _products = [];
  List<String> _categories = [];
  bool _loadingProducts = false;
  String? _productError;

  final _searchCtrl = TextEditingController();
  String _selectedCategory = '';
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _loadStores();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadStores() async {
    setState(() {
      _loadingStores = true;
      _storeError = null;
    });
    try {
      final stores = await client.catalog.getStores();
      if (!mounted) return;
      setState(() {
        _stores = stores;
        _loadingStores = false;
      });

      final pendingId = widget.appState.pendingStoreId;
      if (pendingId != null && widget.appState.isLoggedIn) {
        widget.appState.pendingStoreId = null;
        final match = stores.where((s) => s.id == pendingId).toList();
        if (match.isNotEmpty) {
          _openStore(match.first);
        }
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _storeError = friendlyError(e);
        _loadingStores = false;
      });
    }
  }

  Future<void> _openStore(Store store) async {
    _searchCtrl.clear();
    setState(() {
      _selectedStore = store;
      _selectedCategory = '';
      _products = [];
      _categories = [];
    });
    await _loadProducts(refreshCategories: true);
  }

  Future<void> _loadProducts({bool refreshCategories = false}) async {
    final store = _selectedStore;
    if (store == null) return;
    setState(() {
      _loadingProducts = true;
      _productError = null;
    });
    try {
      final res = await client.catalog.getStoreProducts(
        store.id!,
        search: _searchCtrl.text.trim().isEmpty
            ? null
            : _searchCtrl.text.trim(),
        category: _selectedCategory.isEmpty ? null : _selectedCategory,
      );
      if (!mounted) return;
      setState(() {
        _selectedStore = res.store;
        _products = res.products;
        if (refreshCategories) _categories = res.categories;
        _loadingProducts = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _productError = friendlyError(e);
        _loadingProducts = false;
      });
    }
  }

  void _onSearchChanged(String _) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 300),
      () => _loadProducts(refreshCategories: false),
    );
  }

  Future<void> _handleAddToCart(Product product) async {
    final store = _selectedStore;
    if (store == null) return;

    if (!widget.appState.isLoggedIn) {
      widget.appState.pendingStoreId = store.id;
      await _showLoginPrompt();
      return;
    }

    var replace = false;
    if (widget.appState.needsStoreSwitch(store.id!)) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Start a new cart?'),
          content: Text(
            'Your cart has items from ${widget.appState.cartStoreName}. '
            'Clear it and start a new cart with ${store.name}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Clear & add'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      replace = true;
    }

    final error = widget.appState.addToCart(
      store: store,
      product: product,
      replaceExistingStore: replace,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(error ?? 'Added "${product.name}" to cart'),
        backgroundColor: error != null
            ? UniKartColors.warning
            : UniKartColors.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _showLoginPrompt() async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🔒', style: TextStyle(fontSize: 40)),
              const SizedBox(height: 10),
              const Text(
                'Please log in to add items to your cart',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              const Text(
                'It only takes a moment, and you will come back to this store.',
                textAlign: TextAlign.center,
                style: TextStyle(color: UniKartColors.textMuted, fontSize: 13),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    widget.onOpenLogin();
                  },
                  child: const Text('Login'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    widget.onOpenRegister();
                  },
                  child: const Text('Create account'),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Keep browsing'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openCartSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => ListenableBuilder(
        listenable: widget.appState,
        builder: (ctx, _) {
          final items = widget.appState.cartItems;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Your Cart',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  if (items.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Text(
                        'Your cart is empty.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: UniKartColors.textMuted),
                      ),
                    )
                  else ...[
                    Text(
                      'From: ${widget.appState.cartStoreName}',
                      style: const TextStyle(
                        color: UniKartColors.textMuted,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(ctx).size.height * 0.45,
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        '${formatRupee(item.price)} each',
                                        style: const TextStyle(
                                          color: UniKartColors.textMuted,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => widget.appState
                                      .decrementItem(item.productId),
                                  icon: const Icon(Icons.remove_circle_outline),
                                  visualDensity: VisualDensity.compact,
                                ),
                                Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => widget.appState
                                      .incrementItem(item.productId),
                                  icon: const Icon(Icons.add_circle_outline),
                                  visualDensity: VisualDensity.compact,
                                ),
                                IconButton(
                                  onPressed: () => widget.appState.removeItem(
                                    item.productId,
                                  ),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: UniKartColors.danger,
                                  ),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          formatRupee(widget.appState.cartTotal),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: UniKartColors.navy,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _openCheckoutDialog();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: UniKartColors.success,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Proceed to checkout'),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openCheckoutDialog() async {
    try {
      final locations = await client.order.getLocations();
      if (!mounted) return;
      final placed = await showDialog<bool>(
        context: context,
        builder: (ctx) => _CheckoutDialog(
          appState: widget.appState,
          locations: locations,
        ),
      );
      if (placed == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Order placed successfully!'),
            backgroundColor: UniKartColors.success,
          ),
        );
        widget.onOpenOrders();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e)),
          backgroundColor: UniKartColors.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final loggedIn = widget.appState.isLoggedIn;
        final cartCount = widget.appState.cartCount;
        return Scaffold(
          appBar: UniKartAppBar(
            title: '🛒 UniKart',
            gradient: UniKartColors.customerGradient,
            leading: IconButton(
              icon: const Icon(Icons.home_outlined),
              tooltip: 'Home',
              onPressed: widget.onGoHome,
            ),
            actions: [
              if (loggedIn) ...[
                TextButton(
                  onPressed: widget.onOpenOrders,
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  child: const Text('Orders'),
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    IconButton(
                      onPressed: _openCartSheet,
                      icon: const Icon(Icons.shopping_cart_outlined),
                      tooltip: 'Cart',
                    ),
                    if (cartCount > 0)
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1,
                          ),
                          decoration: const BoxDecoration(
                            color: UniKartColors.danger,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$cartCount',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                IconButton(
                  onPressed: () async {
                    await widget.appState.signOut();
                    widget.onGoHome();
                  },
                  icon: const Icon(Icons.logout),
                  tooltip: 'Logout',
                ),
              ] else ...[
                TextButton(
                  onPressed: widget.onOpenLogin,
                  style: TextButton.styleFrom(foregroundColor: Colors.white),
                  child: const Text('Login'),
                ),
              ],
            ],
          ),
          body: _selectedStore == null
              ? _buildStoresView()
              : _buildProductsView(_selectedStore!),
        );
      },
    );
  }

  Widget _buildStoresView() {
    if (_loadingStores) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_storeError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _storeError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: UniKartColors.danger),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadStores,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadStores,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResponsiveContainer(
            maxWidth: 1120,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Choose a campus store',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: UniKartColors.navy,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Pick a shop to see what it sells.',
                  style: TextStyle(color: UniKartColors.textMuted),
                ),
                const SizedBox(height: 16),
                if (_stores.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      'No stores available yet.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: UniKartColors.textMuted),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth >= 900
                          ? 3
                          : constraints.maxWidth >= 580
                          ? 2
                          : 1;
                      const spacing = 16.0;
                      final itemWidth =
                          (constraints.maxWidth - spacing * (cols - 1)) / cols;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: _stores
                            .map(
                              (s) => SizedBox(
                                width: itemWidth,
                                child: UniKartCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Container(
                                        height: 100,
                                        decoration: const BoxDecoration(
                                          gradient:
                                              UniKartColors.customerGradient,
                                        ),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          '🏪',
                                          style: TextStyle(fontSize: 42),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              s.name,
                                              style: const TextStyle(
                                                fontSize: 17,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '📍 ${s.location}',
                                              style: const TextStyle(
                                                color: UniKartColors.textMuted,
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            ElevatedButton(
                                              onPressed: () => _openStore(s),
                                              child: const Text(
                                                'Browse products',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsView(Store store) {
    return RefreshIndicator(
      onRefresh: () => _loadProducts(refreshCategories: true),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ResponsiveContainer(
            maxWidth: 1120,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() => _selectedStore = null);
                      _loadStores();
                    },
                    style: TextButton.styleFrom(padding: EdgeInsets.zero),
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('All stores'),
                  ),
                ),
                Text(
                  store.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: UniKartColors.navy,
                  ),
                ),
                Text(
                  '📍 ${store.location}',
                  style: const TextStyle(color: UniKartColors.textMuted),
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final searchField = TextField(
                      controller: _searchCtrl,
                      onChanged: _onSearchChanged,
                      decoration: const InputDecoration(
                        hintText: 'Search products...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    );
                    final categoryField = DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: [
                        const DropdownMenuItem(
                          value: '',
                          child: Text('All categories'),
                        ),
                        ..._categories.map(
                          (c) => DropdownMenuItem(value: c, child: Text(c)),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => _selectedCategory = value ?? '');
                        _loadProducts(refreshCategories: false);
                      },
                    );
                    if (constraints.maxWidth >= 680) {
                      return Row(
                        children: [
                          Expanded(flex: 2, child: searchField),
                          const SizedBox(width: 12),
                          Expanded(flex: 1, child: categoryField),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        searchField,
                        const SizedBox(height: 10),
                        categoryField,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                if (_loadingProducts)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_productError != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        Text(
                          _productError!,
                          style: const TextStyle(color: UniKartColors.danger),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () =>
                              _loadProducts(refreshCategories: true),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                else if (_products.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Text(
                      'No products found.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: UniKartColors.textMuted),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth >= 900
                          ? 3
                          : constraints.maxWidth >= 580
                          ? 2
                          : 1;
                      const spacing = 16.0;
                      final itemWidth =
                          (constraints.maxWidth - spacing * (cols - 1)) / cols;
                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: _products
                            .map(
                              (p) => SizedBox(
                                width: itemWidth,
                                child: UniKartCard(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Container(
                                        height: 88,
                                        decoration: const BoxDecoration(
                                          gradient: UniKartColors
                                              .productThumbGradient,
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          categoryEmoji(p.category),
                                          style: const TextStyle(fontSize: 38),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(14),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            StatusPill(
                                              label: p.category,
                                              color: UniKartColors.textMuted,
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              p.name,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      formatRupee(p.price),
                                                      style: const TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color:
                                                            UniKartColors.navy,
                                                      ),
                                                    ),
                                                    Text(
                                                      p.stock > 0
                                                          ? '${p.stock} in stock'
                                                          : 'Out of stock',
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color: p.stock > 0
                                                            ? UniKartColors
                                                                  .success
                                                            : UniKartColors
                                                                  .danger,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                OutlinedButton(
                                                  onPressed: p.stock == 0
                                                      ? null
                                                      : () =>
                                                            _handleAddToCart(p),
                                                  child: const Text(
                                                    'Add to cart',
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckoutDialog extends StatefulWidget {
  const _CheckoutDialog({required this.appState, required this.locations});

  final AppState appState;
  final List<Location> locations;

  @override
  State<_CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<_CheckoutDialog> {
  int? _locationId;
  bool _submitting = false;
  String? _error;

  Future<void> _placeOrder() async {
    if (_locationId == null) {
      setState(() => _error = 'Please choose a delivery location.');
      return;
    }
    final storeId = widget.appState.cartStoreId;
    if (storeId == null || widget.appState.cartItems.isEmpty) {
      setState(() => _error = 'Your cart is empty.');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      // Only product ids and quantities are sent; server computes prices/total.
      await client.order.placeOrder(
        storeId,
        _locationId!,
        widget.appState.cartItems
            .map(
              (i) => CartItemInput(
                productId: i.productId,
                quantity: i.quantity,
              ),
            )
            .toList(),
      );
      widget.appState.clearCart();
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = friendlyError(e);
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final grouped = <LocationType, List<Location>>{};
    for (final loc in widget.locations) {
      grouped.putIfAbsent(loc.type, () => []).add(loc);
    }

    final dropdownItems = <DropdownMenuItem<int>>[];
    for (final type in LocationType.values) {
      final list = grouped[type];
      if (list == null || list.isEmpty) continue;
      for (final loc in list) {
        dropdownItems.add(
          DropdownMenuItem(
            value: loc.id!,
            child: Text('${locationTypeLabel(type)} · ${loc.name}'),
          ),
        );
      }
    }

    return AlertDialog(
      title: const Text('Checkout'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_error != null) ...[
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: UniKartColors.danger.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: UniKartColors.danger,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            Text(
              widget.appState.cartStoreName,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            ...widget.appState.cartItems.map(
              (i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text('${i.name} × ${i.quantity}')),
                    Text(formatRupee(i.price * i.quantity)),
                  ],
                ),
              ),
            ),
            const Divider(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  formatRupee(widget.appState.cartTotal),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<int>(
              initialValue: _locationId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Deliver to'),
              hint: const Text('Select a location...'),
              items: dropdownItems,
              onChanged: (v) => setState(() => _locationId = v),
            ),
            const SizedBox(height: 10),
            const Text(
              'Payment: cash on delivery',
              style: TextStyle(color: UniKartColors.textMuted, fontSize: 12),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.pop(context, false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _submitting ? null : _placeOrder,
          style: ElevatedButton.styleFrom(
            backgroundColor: UniKartColors.success,
          ),
          child: _submitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Place order'),
        ),
      ],
    );
  }
}
