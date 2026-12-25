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
import 'store_status.dart' as _irv9jr2a;

abstract class StoreSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoreSummary._({
    required this.id,
    required this.name,
    required this.location,
    required this.status,
    required this.ownerName,
    required this.productCount,
    required this.orderCount,
  });

  factory StoreSummary({
    required int id,
    required String name,
    required String location,
    required _irv9jr2a.StoreStatus status,
    required String ownerName,
    required int productCount,
    required int orderCount,
  }) = _StoreSummaryImpl;

  factory StoreSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoreSummary(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      location: jsonSerialization['location'] as String,
      status: _irv9jr2a.StoreStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      ownerName: jsonSerialization['ownerName'] as String,
      productCount: jsonSerialization['productCount'] as int,
      orderCount: jsonSerialization['orderCount'] as int,
    );
  }

  int id;

  String name;

  String location;

  _irv9jr2a.StoreStatus status;

  String ownerName;

  int productCount;

  int orderCount;

  /// Returns a shallow copy of this [StoreSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoreSummary copyWith({
    int? id,
    String? name,
    String? location,
    _irv9jr2a.StoreStatus? status,
    String? ownerName,
    int? productCount,
    int? orderCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoreSummary',
      'id': id,
      'name': name,
      'location': location,
      'status': status.toJson(),
      'ownerName': ownerName,
      'productCount': productCount,
      'orderCount': orderCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoreSummary',
      'id': id,
      'name': name,
      'location': location,
      'status': status.toJson(),
      'ownerName': ownerName,
      'productCount': productCount,
      'orderCount': orderCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoreSummaryImpl extends StoreSummary {
  _StoreSummaryImpl({
    required int id,
    required String name,
    required String location,
    required _irv9jr2a.StoreStatus status,
    required String ownerName,
    required int productCount,
    required int orderCount,
  }) : super._(
         id: id,
         name: name,
         location: location,
         status: status,
         ownerName: ownerName,
         productCount: productCount,
         orderCount: orderCount,
       );

  /// Returns a shallow copy of this [StoreSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoreSummary copyWith({
    int? id,
    String? name,
    String? location,
    _irv9jr2a.StoreStatus? status,
    String? ownerName,
    int? productCount,
    int? orderCount,
  }) {
    return StoreSummary(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      status: status ?? this.status,
      ownerName: ownerName ?? this.ownerName,
      productCount: productCount ?? this.productCount,
      orderCount: orderCount ?? this.orderCount,
    );
  }
}
