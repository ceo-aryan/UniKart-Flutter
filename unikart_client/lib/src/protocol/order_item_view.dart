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

abstract class OrderItemView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrderItemView._({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory OrderItemView({
    required int productId,
    required String name,
    required int quantity,
    required double price,
  }) = _OrderItemViewImpl;

  factory OrderItemView.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrderItemView(
      productId: jsonSerialization['productId'] as int,
      name: jsonSerialization['name'] as String,
      quantity: jsonSerialization['quantity'] as int,
      price: (jsonSerialization['price'] as num).toDouble(),
    );
  }

  int productId;

  String name;

  int quantity;

  double price;

  /// Returns a shallow copy of this [OrderItemView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrderItemView copyWith({
    int? productId,
    String? name,
    int? quantity,
    double? price,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrderItemView',
      'productId': productId,
      'name': name,
      'quantity': quantity,
      'price': price,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrderItemView',
      'productId': productId,
      'name': name,
      'quantity': quantity,
      'price': price,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OrderItemViewImpl extends OrderItemView {
  _OrderItemViewImpl({
    required int productId,
    required String name,
    required int quantity,
    required double price,
  }) : super._(
         productId: productId,
         name: name,
         quantity: quantity,
         price: price,
       );

  /// Returns a shallow copy of this [OrderItemView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrderItemView copyWith({
    int? productId,
    String? name,
    int? quantity,
    double? price,
  }) {
    return OrderItemView(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
    );
  }
}
