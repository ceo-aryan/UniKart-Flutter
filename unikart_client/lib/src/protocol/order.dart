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
import 'order_status.dart' as _idpqotwg;

abstract class Order
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Order._({
    this.id,
    required this.userId,
    required this.storeId,
    required this.locationId,
    required this.total,
    _idpqotwg.OrderStatus? status,
    this.deliveryId,
    DateTime? createdAt,
  }) : status = status ?? _idpqotwg.OrderStatus.placed,
       createdAt = createdAt ?? DateTime.now();

  factory Order({
    int? id,
    required int userId,
    required int storeId,
    required int locationId,
    required double total,
    _idpqotwg.OrderStatus? status,
    int? deliveryId,
    DateTime? createdAt,
  }) = _OrderImpl;

  factory Order.fromJson(Map<String, dynamic> jsonSerialization) {
    return Order(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      storeId: jsonSerialization['storeId'] as int,
      locationId: jsonSerialization['locationId'] as int,
      total: (jsonSerialization['total'] as num).toDouble(),
      status: jsonSerialization['status'] == null
          ? null
          : _idpqotwg.OrderStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      deliveryId: jsonSerialization['deliveryId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  int storeId;

  int locationId;

  double total;

  _idpqotwg.OrderStatus status;

  int? deliveryId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Order copyWith({
    int? id,
    int? userId,
    int? storeId,
    int? locationId,
    double? total,
    _idpqotwg.OrderStatus? status,
    int? deliveryId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'userId': userId,
      'storeId': storeId,
      'locationId': locationId,
      'total': total,
      'status': status.toJson(),
      if (deliveryId != null) 'deliveryId': deliveryId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'userId': userId,
      'storeId': storeId,
      'locationId': locationId,
      'total': total,
      'status': status.toJson(),
      if (deliveryId != null) 'deliveryId': deliveryId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderImpl extends Order {
  _OrderImpl({
    int? id,
    required int userId,
    required int storeId,
    required int locationId,
    required double total,
    _idpqotwg.OrderStatus? status,
    int? deliveryId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         storeId: storeId,
         locationId: locationId,
         total: total,
         status: status,
         deliveryId: deliveryId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Order copyWith({
    Object? id = _Undefined,
    int? userId,
    int? storeId,
    int? locationId,
    double? total,
    _idpqotwg.OrderStatus? status,
    Object? deliveryId = _Undefined,
    DateTime? createdAt,
  }) {
    return Order(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      storeId: storeId ?? this.storeId,
      locationId: locationId ?? this.locationId,
      total: total ?? this.total,
      status: status ?? this.status,
      deliveryId: deliveryId is int? ? deliveryId : this.deliveryId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
