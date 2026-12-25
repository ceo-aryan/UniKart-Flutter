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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:unikart_server/src/generated/protocol.dart' as _irs1xlba;
import 'product.dart' as _i8ctgxfn;
import 'store.dart' as _ixrn3cz3;

abstract class StoreProductsResponse
    implements _is.SerializableModel, _is.ProtocolSerialization {
  StoreProductsResponse._({
    required this.store,
    required this.products,
    required this.categories,
  });

  factory StoreProductsResponse({
    required _ixrn3cz3.Store store,
    required List<_i8ctgxfn.Product> products,
    required List<String> categories,
  }) = _StoreProductsResponseImpl;

  factory StoreProductsResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StoreProductsResponse(
      store: _irs1xlba.Protocol().deserialize<_ixrn3cz3.Store>(
        jsonSerialization['store'],
      ),
      products: _irs1xlba.Protocol().deserialize<List<_i8ctgxfn.Product>>(
        jsonSerialization['products'],
      ),
      categories: _irs1xlba.Protocol().deserialize<List<String>>(
        jsonSerialization['categories'],
      ),
    );
  }

  _ixrn3cz3.Store store;

  List<_i8ctgxfn.Product> products;

  List<String> categories;

  /// Returns a shallow copy of this [StoreProductsResponse]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StoreProductsResponse copyWith({
    _ixrn3cz3.Store? store,
    List<_i8ctgxfn.Product>? products,
    List<String>? categories,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoreProductsResponse',
      'store': store.toJson(),
      'products': products.toJson(valueToJson: (v) => v.toJson()),
      'categories': categories.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoreProductsResponse',
      'store': store.toJsonForProtocol(),
      'products': products.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'categories': categories.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _StoreProductsResponseImpl extends StoreProductsResponse {
  _StoreProductsResponseImpl({
    required _ixrn3cz3.Store store,
    required List<_i8ctgxfn.Product> products,
    required List<String> categories,
  }) : super._(
         store: store,
         products: products,
         categories: categories,
       );

  /// Returns a shallow copy of this [StoreProductsResponse]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StoreProductsResponse copyWith({
    _ixrn3cz3.Store? store,
    List<_i8ctgxfn.Product>? products,
    List<String>? categories,
  }) {
    return StoreProductsResponse(
      store: store ?? this.store.copyWith(),
      products: products ?? this.products.map((e0) => e0.copyWith()).toList(),
      categories: categories ?? this.categories.map((e0) => e0).toList(),
    );
  }
}
