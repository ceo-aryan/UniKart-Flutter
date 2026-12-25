import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

const _orderSteps = [
  OrderStatus.placed,
  OrderStatus.accepted,
  OrderStatus.ready,
  OrderStatus.outForDelivery,
  OrderStatus.delivered,
];

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({
    super.key,
    required this.appState,
    required this.onOpenShop,
    required this.onSignedOut,
  });

  final AppState appState;
  final VoidCallback onOpenShop;
  final VoidCallback onSignedOut;

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List<OrderView> _orders = [];
  bool _loading = true;
  String? _error;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _loadOrders();
    // Refresh customer order statuses every 10 seconds.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _loadOrders(silent: true),
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _loadOrders({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final orders = await client.order.myOrders();
      if (!mounted) return;
      setState(() {
        _orders = orders;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      if (!silent) {
        setState(() {
          _error = friendlyError(e);
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UniKartAppBar(
        title: 'UniKart',
        gradient: UniKartColors.customerGradient,
        actions: [
          TextButton(
            onPressed: widget.onOpenShop,
            style: TextButton.styleFrom(foregroundColor: Colors.white),
            child: const Text('Shop'),
          ),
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
      body: RefreshIndicator(
        onRefresh: _loadOrders,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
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
                onPressed: _loadOrders,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ResponsiveContainer(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'My Orders',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: UniKartColors.navy,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Status refreshes automatically every 10 seconds.',
                style: TextStyle(color: UniKartColors.textMuted, fontSize: 12),
              ),
              const SizedBox(height: 14),
              if (_orders.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                    'You have not placed any orders yet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: UniKartColors.textMuted),
                  ),
                )
              else
                ..._orders.map((o) => _OrderCard(order: o)),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final OrderView order;

  @override
  Widget build(BuildContext context) {
    final rejected = order.status == OrderStatus.rejected;
    final step = _orderSteps.indexOf(order.status);
    final progress = rejected ? 1.0 : (step + 1) / _orderSteps.length;
    final meta = orderStatusMeta(order.status);
    final barColor = rejected
        ? UniKartColors.danger
        : order.status == OrderStatus.delivered
        ? UniKartColors.success
        : UniKartColors.blue;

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
                    'Order #${order.id} · ${order.storeName}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  formatRupee(order.total),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: UniKartColors.navy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${formatTimestamp(order.createdAt)} · Deliver to: ${order.locationName}',
              style: const TextStyle(
                color: UniKartColors.textMuted,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text(
                  '${item.name} × ${item.quantity} — ${formatRupee(item.price * item.quantity)}',
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: const Color(0xFFE2E8F0),
                color: barColor,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              meta.label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: rejected ? UniKartColors.danger : UniKartColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
