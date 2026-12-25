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

abstract class Store
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Store._({
    this.id,
    required this.name,
    required this.location,
    required this.ownerId,
    _irv9jr2a.StoreStatus? status,
  }) : status = status ?? _irv9jr2a.StoreStatus.pending;

  factory Store({
    int? id,
    required String name,
    required String location,
    required int ownerId,
    _irv9jr2a.StoreStatus? status,
  }) = _StoreImpl;

  factory Store.fromJson(Map<String, dynamic> jsonSerialization) {
    return Store(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      location: jsonSerialization['location'] as String,
      ownerId: jsonSerialization['ownerId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _irv9jr2a.StoreStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String location;

  int ownerId;

  _irv9jr2a.StoreStatus status;

  /// Returns a shallow copy of this [Store]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Store copyWith({
    int? id,
    String? name,
    String? location,
    int? ownerId,
    _irv9jr2a.StoreStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Store',
      if (id != null) 'id': id,
      'name': name,
      'location': location,
      'ownerId': ownerId,
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Store',
      if (id != null) 'id': id,
      'name': name,
      'location': location,
      'ownerId': ownerId,
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoreImpl extends Store {
  _StoreImpl({
    int? id,
    required String name,
    required String location,
    required int ownerId,
    _irv9jr2a.StoreStatus? status,
  }) : super._(
         id: id,
         name: name,
         location: location,
         ownerId: ownerId,
         status: status,
       );

  /// Returns a shallow copy of this [Store]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Store copyWith({
    Object? id = _Undefined,
    String? name,
    String? location,
    int? ownerId,
    _irv9jr2a.StoreStatus? status,
  }) {
    return Store(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      ownerId: ownerId ?? this.ownerId,
      status: status ?? this.status,
    );
  }
}
