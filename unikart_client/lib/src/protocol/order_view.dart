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
import 'package:unikart_client/src/protocol/protocol.dart' as _iynw9sd4;
import 'order_item_view.dart' as _i0lf3r7b;
import 'order_status.dart' as _idpqotwg;

abstract class OrderView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderView._({
    required this.id,
    required this.storeId,
    required this.storeName,
    required this.storeLocation,
    required this.locationId,
    required this.locationName,
    required this.customerName,
    this.deliveryName,
    required this.total,
    required this.status,
    required this.createdAt,
    required this.items,
  });

  factory OrderView({
    required int id,
    required int storeId,
    required String storeName,
    required String storeLocation,
    required int locationId,
    required String locationName,
    required String customerName,
    String? deliveryName,
    required double total,
    required _idpqotwg.OrderStatus status,
    required DateTime createdAt,
    required List<_i0lf3r7b.OrderItemView> items,
  }) = _OrderViewImpl;

  factory OrderView.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderView(
      id: jsonSerialization['id'] as int,
      storeId: jsonSerialization['storeId'] as int,
      storeName: jsonSerialization['storeName'] as String,
      storeLocation: jsonSerialization['storeLocation'] as String,
      locationId: jsonSerialization['locationId'] as int,
      locationName: jsonSerialization['locationName'] as String,
      customerName: jsonSerialization['customerName'] as String,
      deliveryName: jsonSerialization['deliveryName'] as String?,
      total: (jsonSerialization['total'] as num).toDouble(),
      status: _idpqotwg.OrderStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      items: _iynw9sd4.Protocol().deserialize<List<_i0lf3r7b.OrderItemView>>(
        jsonSerialization['items'],
      ),
    );
  }

  int id;

  int storeId;

  String storeName;

  String storeLocation;

  int locationId;

  String locationName;

  String customerName;

  String? deliveryName;

  double total;

  _idpqotwg.OrderStatus status;

  DateTime createdAt;

  List<_i0lf3r7b.OrderItemView> items;

  /// Returns a shallow copy of this [OrderView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderView copyWith({
    int? id,
    int? storeId,
    String? storeName,
    String? storeLocation,
    int? locationId,
    String? locationName,
    String? customerName,
    String? deliveryName,
    double? total,
    _idpqotwg.OrderStatus? status,
    DateTime? createdAt,
    List<_i0lf3r7b.OrderItemView>? items,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderView',
      'id': id,
      'storeId': storeId,
      'storeName': storeName,
      'storeLocation': storeLocation,
      'locationId': locationId,
      'locationName': locationName,
      'customerName': customerName,
      if (deliveryName != null) 'deliveryName': deliveryName,
      'total': total,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderView',
      'id': id,
      'storeId': storeId,
      'storeName': storeName,
      'storeLocation': storeLocation,
      'locationId': locationId,
      'locationName': locationName,
      'customerName': customerName,
      if (deliveryName != null) 'deliveryName': deliveryName,
      'total': total,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderViewImpl extends OrderView {
  _OrderViewImpl({
    required int id,
    required int storeId,
    required String storeName,
    required String storeLocation,
    required int locationId,
    required String locationName,
    required String customerName,
    String? deliveryName,
    required double total,
    required _idpqotwg.OrderStatus status,
    required DateTime createdAt,
    required List<_i0lf3r7b.OrderItemView> items,
  }) : super._(
         id: id,
         storeId: storeId,
         storeName: storeName,
         storeLocation: storeLocation,
         locationId: locationId,
         locationName: locationName,
         customerName: customerName,
         deliveryName: deliveryName,
         total: total,
         status: status,
         createdAt: createdAt,
         items: items,
       );

  /// Returns a shallow copy of this [OrderView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderView copyWith({
    int? id,
    int? storeId,
    String? storeName,
    String? storeLocation,
    int? locationId,
    String? locationName,
    String? customerName,
    Object? deliveryName = _Undefined,
    double? total,
    _idpqotwg.OrderStatus? status,
    DateTime? createdAt,
    List<_i0lf3r7b.OrderItemView>? items,
  }) {
    return OrderView(
      id: id ?? this.id,
      storeId: storeId ?? this.storeId,
      storeName: storeName ?? this.storeName,
      storeLocation: storeLocation ?? this.storeLocation,
      locationId: locationId ?? this.locationId,
      locationName: locationName ?? this.locationName,
      customerName: customerName ?? this.customerName,
      deliveryName: deliveryName is String? ? deliveryName : this.deliveryName,
      total: total ?? this.total,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
    );
  }
}
