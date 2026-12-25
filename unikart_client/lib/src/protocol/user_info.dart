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
import 'user_role.dart' as _ir0y0iu6;

abstract class UserInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserInfo._({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory UserInfo({
    required int id,
    required String name,
    required String email,
    required _ir0y0iu6.UserRole role,
  }) = _UserInfoImpl;

  factory UserInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserInfo(
      id: jsonSerialization['id'] as int,
      name: jsonSerialization['name'] as String,
      email: jsonSerialization['email'] as String,
      role: _ir0y0iu6.UserRole.fromJson((jsonSerialization['role'] as String)),
    );
  }

  int id;

  String name;

  String email;

  _ir0y0iu6.UserRole role;

  /// Returns a shallow copy of this [UserInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserInfo copyWith({
    int? id,
    String? name,
    String? email,
    _ir0y0iu6.UserRole? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserInfo',
      'id': id,
      'name': name,
      'email': email,
      'role': role.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserInfo',
      'id': id,
      'name': name,
      'email': email,
      'role': role.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UserInfoImpl extends UserInfo {
  _UserInfoImpl({
    required int id,
    required String name,
    required String email,
    required _ir0y0iu6.UserRole role,
  }) : super._(
         id: id,
         name: name,
         email: email,
         role: role,
       );

  /// Returns a shallow copy of this [UserInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserInfo copyWith({
    int? id,
    String? name,
    String? email,
    _ir0y0iu6.UserRole? role,
  }) {
    return UserInfo(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
    );
  }
}
