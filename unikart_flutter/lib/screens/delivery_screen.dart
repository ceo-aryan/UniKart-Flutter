import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:unikart_client/unikart_client.dart';

import '../client.dart';
import '../state/app_state.dart';
import '../theme/unikart_theme.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({
    super.key,
    required this.appState,
    required this.onSignedOut,
  });

  final AppState appState;
  final VoidCallback onSignedOut;

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  List<OrderView> _available = [];
  List<OrderView> _mine = [];
  bool _loading = true;
  String? _error;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _loadAll();
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _loadAll(silent: true),
    );
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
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

  Future<void> _loadAll({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final results = await Future.wait([
        client.delivery.availableOrders(),
        client.delivery.myDeliveries(),
      ]);
      if (!mounted) return;
      setState(() {
        _available = results[0];
        _mine = results[1];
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

  Future<void> _pickup(int orderId) async {
    try {
      await client.delivery.pickupOrder(orderId);
      _showSnack('Order #$orderId picked up');
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
    await _loadAll(silent: true);
  }

  Future<void> _deliver(int orderId) async {
    try {
      await client.delivery.deliverOrder(orderId);
      _showSnack('Order #$orderId delivered');
    } catch (e) {
      _showSnack(friendlyError(e), isError: true);
    }
    await _loadAll(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    final active = _mine
        .where((o) => o.status == OrderStatus.outForDelivery)
        .toList();
    final done = _mine.where((o) => o.status == OrderStatus.delivered).toList();

    return Scaffold(
      appBar: UniKartAppBar(
        title: 'UniKart · Delivery',
        gradient: UniKartColors.deliveryGradient,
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
          : RefreshIndicator(
              onRefresh: _loadAll,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  ResponsiveContainer(
                    maxWidth: 820,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'My current deliveries',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: UniKartColors.navy,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (active.isEmpty)
                          const _EmptyLine('You have no active deliveries.')
                        else
                          ...active.map((o) => _card(o, _CardMode.active)),
                        const SizedBox(height: 18),
                        const Text(
                          'Available pickups',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: UniKartColors.navy,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (_available.isEmpty)
                          const _EmptyLine('No orders are waiting for pickup.')
                        else
                          ..._available.map(
                            (o) => _card(o, _CardMode.available),
                          ),
                        const SizedBox(height: 18),
                        const Text(
                          'Completed deliveries',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: UniKartColors.navy,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (done.isEmpty)
                          const _EmptyLine('No completed deliveries yet.')
                        else
                          ...done.map((o) => _card(o, _CardMode.done)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _card(OrderView o, _CardMode mode) {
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
                Text(
                  'Order #${o.id}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Collect ${formatRupee(o.total)}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: UniKartColors.navy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Pickup: ${o.storeName} (${o.storeLocation})',
              style: const TextStyle(fontSize: 13),
            ),
            Text(
              'Deliver to: ${o.locationName}',
              style: const TextStyle(fontSize: 13),
            ),
            Text(
              'Customer: ${o.customerName}',
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 8),
            ...o.items.map(
              (i) => Text(
                '${i.name} × ${i.quantity}',
                style: const TextStyle(
                  color: UniKartColors.textMuted,
                  fontSize: 12.5,
                ),
              ),
            ),
            const SizedBox(height: 12),
            switch (mode) {
              _CardMode.available => ElevatedButton(
                onPressed: () => _pickup(o.id),
                style: ElevatedButton.styleFrom(
                  backgroundColor: UniKartColors.success,
                ),
                child: const Text('Pick up'),
              ),
              _CardMode.active => ElevatedButton(
                onPressed: () => _deliver(o.id),
                child: const Text('Mark delivered'),
              ),
              _CardMode.done => const StatusPill(
                label: 'Delivered',
                color: UniKartColors.success,
              ),
            },
          ],
        ),
      ),
    );
  }
}

enum _CardMode { available, active, done }

class _EmptyLine extends StatelessWidget {
  const _EmptyLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(text, style: const TextStyle(color: UniKartColors.textMuted)),
    );
  }
}
