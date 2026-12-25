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
import 'location_type.dart' as _ii2pj1tq;

abstract class Location
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Location._({
    this.id,
    required this.name,
    required this.type,
  });

  factory Location({
    int? id,
    required String name,
    required _ii2pj1tq.LocationType type,
  }) = _LocationImpl;

  factory Location.fromJson(Map<String, dynamic> jsonSerialization) {
    return Location(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      type: _ii2pj1tq.LocationType.fromJson(
        (jsonSerialization['type'] as String),
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  _ii2pj1tq.LocationType type;

  /// Returns a shallow copy of this [Location]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Location copyWith({
    int? id,
    String? name,
    _ii2pj1tq.LocationType? type,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Location',
      if (id != null) 'id': id,
      'name': name,
      'type': type.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Location',
      if (id != null) 'id': id,
      'name': name,
      'type': type.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LocationImpl extends Location {
  _LocationImpl({
    int? id,
    required String name,
    required _ii2pj1tq.LocationType type,
  }) : super._(
         id: id,
         name: name,
         type: type,
       );

  /// Returns a shallow copy of this [Location]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Location copyWith({
    Object? id = _Undefined,
    String? name,
    _ii2pj1tq.LocationType? type,
  }) {
    return Location(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      type: type ?? this.type,
    );
  }
}
