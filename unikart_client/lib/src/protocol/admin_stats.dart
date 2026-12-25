/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class AdminStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminStats._({
    required this.customers,
    required this.deliveryStaff,
    required this.approvedStores,
    required this.pendingStores,
    required this.totalOrders,
    required this.activeOrders,
    required this.deliveredOrders,
    required this.revenue,
  });

  factory AdminStats({
    required int customers,
    required int deliveryStaff,
    required int approvedStores,
    required int pendingStores,
    required int totalOrders,
    required int activeOrders,
    required int deliveredOrders,
    required double revenue,
  }) = _AdminStatsImpl;

  factory AdminStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminStats(
      customers: jsonSerialization['customers'] as int,
      deliveryStaff: jsonSerialization['deliveryStaff'] as int,
      approvedStores: jsonSerialization['approvedStores'] as int,
      pendingStores: jsonSerialization['pendingStores'] as int,
      totalOrders: jsonSerialization['totalOrders'] as int,
      activeOrders: jsonSerialization['activeOrders'] as int,
      deliveredOrders: jsonSerialization['deliveredOrders'] as int,
      revenue: (jsonSerialization['revenue'] as num).toDouble(),
    );
  }

  int customers;

  int deliveryStaff;

  int approvedStores;

  int pendingStores;

  int totalOrders;

  int activeOrders;

  int deliveredOrders;

  double revenue;

  /// Returns a shallow copy of this [AdminStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminStats copyWith({
    int? customers,
    int? deliveryStaff,
    int? approvedStores,
    int? pendingStores,
    int? totalOrders,
    int? activeOrders,
    int? deliveredOrders,
    double? revenue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminStats',
      'customers': customers,
      'deliveryStaff': deliveryStaff,
      'approvedStores': approvedStores,
      'pendingStores': pendingStores,
      'totalOrders': totalOrders,
      'activeOrders': activeOrders,
      'deliveredOrders': deliveredOrders,
      'revenue': revenue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminStats',
      'customers': customers,
      'deliveryStaff': deliveryStaff,
      'approvedStores': approvedStores,
      'pendingStores': pendingStores,
      'totalOrders': totalOrders,
      'activeOrders': activeOrders,
      'deliveredOrders': deliveredOrders,
      'revenue': revenue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminStatsImpl extends AdminStats {
  _AdminStatsImpl({
    required int customers,
    required int deliveryStaff,
    required int approvedStores,
    required int pendingStores,
    required int totalOrders,
    required int activeOrders,
    required int deliveredOrders,
    required double revenue,
  }) : super._(
         customers: customers,
         deliveryStaff: deliveryStaff,
         approvedStores: approvedStores,
         pendingStores: pendingStores,
         totalOrders: totalOrders,
         activeOrders: activeOrders,
         deliveredOrders: deliveredOrders,
         revenue: revenue,
       );

  /// Returns a shallow copy of this [AdminStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminStats copyWith({
    int? customers,
    int? deliveryStaff,
    int? approvedStores,
    int? pendingStores,
    int? totalOrders,
    int? activeOrders,
    int? deliveredOrders,
    double? revenue,
  }) {
    return AdminStats(
      customers: customers ?? this.customers,
      deliveryStaff: deliveryStaff ?? this.deliveryStaff,
      approvedStores: approvedStores ?? this.approvedStores,
      pendingStores: pendingStores ?? this.pendingStores,
      totalOrders: totalOrders ?? this.totalOrders,
      activeOrders: activeOrders ?? this.activeOrders,
      deliveredOrders: deliveredOrders ?? this.deliveredOrders,
      revenue: revenue ?? this.revenue,
    );
  }
}
