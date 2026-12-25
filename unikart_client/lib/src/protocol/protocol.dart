/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:unikart_client/src/protocol/cart_item_input.dart' as _i9mko1t7;
import 'package:unikart_client/src/protocol/location.dart' as _i80n4s7a;
import 'package:unikart_client/src/protocol/order_view.dart' as _igjnrmn9;
import 'package:unikart_client/src/protocol/product.dart' as _iai7y1mi;
import 'package:unikart_client/src/protocol/store.dart' as _ifz4c5nt;
import 'package:unikart_client/src/protocol/store_summary.dart' as _i7akvnr7;
import 'package:unikart_client/src/protocol/user_info.dart' as _i0v3azmy;
import 'admin_stats.dart' as _iqygks5s;
import 'app_user.dart' as _i2j2xfrn;
import 'cart_item_input.dart' as _ijeh093g;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'location.dart' as _invpl2ua;
import 'location_type.dart' as _ii2pj1tq;
import 'order.dart' as _ir1ryoer;
import 'order_item.dart' as _imuez7sb;
import 'order_item_view.dart' as _i0lf3r7b;
import 'order_status.dart' as _idpqotwg;
import 'order_view.dart' as _ix420ulg;
import 'product.dart' as _i8ctgxfn;
import 'store.dart' as _ixrn3cz3;
import 'store_products_response.dart' as _iddrfd03;
import 'store_status.dart' as _irv9jr2a;
import 'store_summary.dart' as _iwc754dm;
import 'unikart_exception.dart' as _i626ql9u;
import 'user_info.dart' as _iliwsvmu;
import 'user_role.dart' as _ir0y0iu6;
export 'admin_stats.dart';
export 'app_user.dart';
export 'cart_item_input.dart';
export 'greetings/greeting.dart';
export 'location.dart';
export 'location_type.dart';
export 'order.dart';
export 'order_item.dart';
export 'order_item_view.dart';
export 'order_status.dart';
export 'order_view.dart';
export 'product.dart';
export 'store.dart';
export 'store_products_response.dart';
export 'store_status.dart';
export 'store_summary.dart';
export 'unikart_exception.dart';
export 'user_info.dart';
export 'user_role.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iqygks5s.AdminStats>,
          _isc.getType<_i2j2xfrn.AppUser>,
          _isc.getType<_ijeh093g.CartItemInput>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_invpl2ua.Location>,
          _isc.getType<_ii2pj1tq.LocationType>,
          _isc.getType<_ir1ryoer.Order>,
          _isc.getType<_imuez7sb.OrderItem>,
          _isc.getType<_i0lf3r7b.OrderItemView>,
          _isc.getType<_idpqotwg.OrderStatus>,
          _isc.getType<_ix420ulg.OrderView>,
          _isc.getType<_i8ctgxfn.Product>,
          _isc.getType<_ixrn3cz3.Store>,
          _isc.getType<_iddrfd03.StoreProductsResponse>,
          _isc.getType<_irv9jr2a.StoreStatus>,
          _isc.getType<_iwc754dm.StoreSummary>,
          _isc.getType<_i626ql9u.UnikartException>,
          _isc.getType<_iliwsvmu.UserInfo>,
          _isc.getType<_ir0y0iu6.UserRole>,
          _isc.getType<_iqygks5s.AdminStats?>,
          _isc.getType<_i2j2xfrn.AppUser?>,
          _isc.getType<_ijeh093g.CartItemInput?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_invpl2ua.Location?>,
          _isc.getType<_ii2pj1tq.LocationType?>,
          _isc.getType<_ir1ryoer.Order?>,
          _isc.getType<_imuez7sb.OrderItem?>,
          _isc.getType<_i0lf3r7b.OrderItemView?>,
          _isc.getType<_idpqotwg.OrderStatus?>,
          _isc.getType<_ix420ulg.OrderView?>,
          _isc.getType<_i8ctgxfn.Product?>,
          _isc.getType<_ixrn3cz3.Store?>,
          _isc.getType<_iddrfd03.StoreProductsResponse?>,
          _isc.getType<_irv9jr2a.StoreStatus?>,
          _isc.getType<_iwc754dm.StoreSummary?>,
          _isc.getType<_i626ql9u.UnikartException?>,
          _isc.getType<_iliwsvmu.UserInfo?>,
          _isc.getType<_ir0y0iu6.UserRole?>,
          _isc.getType<List<_i0lf3r7b.OrderItemView>>,
          _isc.getType<List<_i8ctgxfn.Product>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i0v3azmy.UserInfo>>,
          _isc.getType<List<_i7akvnr7.StoreSummary>>,
          _isc.getType<List<_igjnrmn9.OrderView>>,
          _isc.getType<List<_i80n4s7a.Location>>,
          _isc.getType<List<_ifz4c5nt.Store>>,
          _isc.getType<List<_i9mko1t7.CartItemInput>>,
          _isc.getType<List<_iai7y1mi.Product>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AdminStats',
          'AppUser',
          'CartItemInput',
          'Greeting',
          'Location',
          'LocationType',
          'Order',
          'OrderItem',
          'OrderItemView',
          'OrderStatus',
          'OrderView',
          'Product',
          'Store',
          'StoreProductsResponse',
          'StoreStatus',
          'StoreSummary',
          'UnikartException',
          'UserInfo',
          'UserRole',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iqygks5s.AdminStats) {
      return _iqygks5s.AdminStats.fromJson(data) as T;
    }
    if (t == _i2j2xfrn.AppUser) {
      return _i2j2xfrn.AppUser.fromJson(data) as T;
    }
    if (t == _ijeh093g.CartItemInput) {
      return _ijeh093g.CartItemInput.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _invpl2ua.Location) {
      return _invpl2ua.Location.fromJson(data) as T;
    }
    if (t == _ii2pj1tq.LocationType) {
      return _ii2pj1tq.LocationType.fromJson(data) as T;
    }
    if (t == _ir1ryoer.Order) {
      return _ir1ryoer.Order.fromJson(data) as T;
    }
    if (t == _imuez7sb.OrderItem) {
      return _imuez7sb.OrderItem.fromJson(data) as T;
    }
    if (t == _i0lf3r7b.OrderItemView) {
      return _i0lf3r7b.OrderItemView.fromJson(data) as T;
    }
    if (t == _idpqotwg.OrderStatus) {
      return _idpqotwg.OrderStatus.fromJson(data) as T;
    }
    if (t == _ix420ulg.OrderView) {
      return _ix420ulg.OrderView.fromJson(data) as T;
    }
    if (t == _i8ctgxfn.Product) {
      return _i8ctgxfn.Product.fromJson(data) as T;
    }
    if (t == _ixrn3cz3.Store) {
      return _ixrn3cz3.Store.fromJson(data) as T;
    }
    if (t == _iddrfd03.StoreProductsResponse) {
      return _iddrfd03.StoreProductsResponse.fromJson(data) as T;
    }
    if (t == _irv9jr2a.StoreStatus) {
      return _irv9jr2a.StoreStatus.fromJson(data) as T;
    }
    if (t == _iwc754dm.StoreSummary) {
      return _iwc754dm.StoreSummary.fromJson(data) as T;
    }
    if (t == _i626ql9u.UnikartException) {
      return _i626ql9u.UnikartException.fromJson(data) as T;
    }
    if (t == _iliwsvmu.UserInfo) {
      return _iliwsvmu.UserInfo.fromJson(data) as T;
    }
    if (t == _ir0y0iu6.UserRole) {
      return _ir0y0iu6.UserRole.fromJson(data) as T;
    }
    if (t == _isc.getType<_iqygks5s.AdminStats?>()) {
      return (data != null ? _iqygks5s.AdminStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijeh093g.CartItemInput?>()) {
      return (data != null ? _ijeh093g.CartItemInput.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_invpl2ua.Location?>()) {
      return (data != null ? _invpl2ua.Location.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ii2pj1tq.LocationType?>()) {
      return (data != null ? _ii2pj1tq.LocationType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir1ryoer.Order?>()) {
      return (data != null ? _ir1ryoer.Order.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imuez7sb.OrderItem?>()) {
      return (data != null ? _imuez7sb.OrderItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0lf3r7b.OrderItemView?>()) {
      return (data != null ? _i0lf3r7b.OrderItemView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idpqotwg.OrderStatus?>()) {
      return (data != null ? _idpqotwg.OrderStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix420ulg.OrderView?>()) {
      return (data != null ? _ix420ulg.OrderView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8ctgxfn.Product?>()) {
      return (data != null ? _i8ctgxfn.Product.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ixrn3cz3.Store?>()) {
      return (data != null ? _ixrn3cz3.Store.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iddrfd03.StoreProductsResponse?>()) {
      return (data != null
              ? _iddrfd03.StoreProductsResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irv9jr2a.StoreStatus?>()) {
      return (data != null ? _irv9jr2a.StoreStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwc754dm.StoreSummary?>()) {
      return (data != null ? _iwc754dm.StoreSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i626ql9u.UnikartException?>()) {
      return (data != null ? _i626ql9u.UnikartException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iliwsvmu.UserInfo?>()) {
      return (data != null ? _iliwsvmu.UserInfo.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir0y0iu6.UserRole?>()) {
      return (data != null ? _ir0y0iu6.UserRole.fromJson(data) : null) as T;
    }
    if (t == List<_i0lf3r7b.OrderItemView>) {
      return (data as List)
              .map((e) => deserialize<_i0lf3r7b.OrderItemView>(e))
              .toList()
          as T;
    }
    if (t == List<_i8ctgxfn.Product>) {
      return (data as List)
              .map((e) => deserialize<_i8ctgxfn.Product>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i0v3azmy.UserInfo>) {
      return (data as List)
              .map((e) => deserialize<_i0v3azmy.UserInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i7akvnr7.StoreSummary>) {
      return (data as List)
              .map((e) => deserialize<_i7akvnr7.StoreSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_igjnrmn9.OrderView>) {
      return (data as List)
              .map((e) => deserialize<_igjnrmn9.OrderView>(e))
              .toList()
          as T;
    }
    if (t == List<_i80n4s7a.Location>) {
      return (data as List)
              .map((e) => deserialize<_i80n4s7a.Location>(e))
              .toList()
          as T;
    }
    if (t == List<_ifz4c5nt.Store>) {
      return (data as List).map((e) => deserialize<_ifz4c5nt.Store>(e)).toList()
          as T;
    }
    if (t == List<_i9mko1t7.CartItemInput>) {
      return (data as List)
              .map((e) => deserialize<_i9mko1t7.CartItemInput>(e))
              .toList()
          as T;
    }
    if (t == List<_iai7y1mi.Product>) {
      return (data as List)
              .map((e) => deserialize<_iai7y1mi.Product>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iqygks5s.AdminStats => 'AdminStats',
      _i2j2xfrn.AppUser => 'AppUser',
      _ijeh093g.CartItemInput => 'CartItemInput',
      _izw8z7ou.Greeting => 'Greeting',
      _invpl2ua.Location => 'Location',
      _ii2pj1tq.LocationType => 'LocationType',
      _ir1ryoer.Order => 'Order',
      _imuez7sb.OrderItem => 'OrderItem',
      _i0lf3r7b.OrderItemView => 'OrderItemView',
      _idpqotwg.OrderStatus => 'OrderStatus',
      _ix420ulg.OrderView => 'OrderView',
      _i8ctgxfn.Product => 'Product',
      _ixrn3cz3.Store => 'Store',
      _iddrfd03.StoreProductsResponse => 'StoreProductsResponse',
      _irv9jr2a.StoreStatus => 'StoreStatus',
      _iwc754dm.StoreSummary => 'StoreSummary',
      _i626ql9u.UnikartException => 'UnikartException',
      _iliwsvmu.UserInfo => 'UserInfo',
      _ir0y0iu6.UserRole => 'UserRole',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('unikart.', '');
    }

    switch (data) {
      case _iqygks5s.AdminStats():
        return 'AdminStats';
      case _i2j2xfrn.AppUser():
        return 'AppUser';
      case _ijeh093g.CartItemInput():
        return 'CartItemInput';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _invpl2ua.Location():
        return 'Location';
      case _ii2pj1tq.LocationType():
        return 'LocationType';
      case _ir1ryoer.Order():
        return 'Order';
      case _imuez7sb.OrderItem():
        return 'OrderItem';
      case _i0lf3r7b.OrderItemView():
        return 'OrderItemView';
      case _idpqotwg.OrderStatus():
        return 'OrderStatus';
      case _ix420ulg.OrderView():
        return 'OrderView';
      case _i8ctgxfn.Product():
        return 'Product';
      case _ixrn3cz3.Store():
        return 'Store';
      case _iddrfd03.StoreProductsResponse():
        return 'StoreProductsResponse';
      case _irv9jr2a.StoreStatus():
        return 'StoreStatus';
      case _iwc754dm.StoreSummary():
        return 'StoreSummary';
      case _i626ql9u.UnikartException():
        return 'UnikartException';
      case _iliwsvmu.UserInfo():
        return 'UserInfo';
      case _ir0y0iu6.UserRole():
        return 'UserRole';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AdminStats') {
      return deserialize<_iqygks5s.AdminStats>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i2j2xfrn.AppUser>(data['data']);
    }
    if (dataClassName == 'CartItemInput') {
      return deserialize<_ijeh093g.CartItemInput>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Location') {
      return deserialize<_invpl2ua.Location>(data['data']);
    }
    if (dataClassName == 'LocationType') {
      return deserialize<_ii2pj1tq.LocationType>(data['data']);
    }
    if (dataClassName == 'Order') {
      return deserialize<_ir1ryoer.Order>(data['data']);
    }
    if (dataClassName == 'OrderItem') {
      return deserialize<_imuez7sb.OrderItem>(data['data']);
    }
    if (dataClassName == 'OrderItemView') {
      return deserialize<_i0lf3r7b.OrderItemView>(data['data']);
    }
    if (dataClassName == 'OrderStatus') {
      return deserialize<_idpqotwg.OrderStatus>(data['data']);
    }
    if (dataClassName == 'OrderView') {
      return deserialize<_ix420ulg.OrderView>(data['data']);
    }
    if (dataClassName == 'Product') {
      return deserialize<_i8ctgxfn.Product>(data['data']);
    }
    if (dataClassName == 'Store') {
      return deserialize<_ixrn3cz3.Store>(data['data']);
    }
    if (dataClassName == 'StoreProductsResponse') {
      return deserialize<_iddrfd03.StoreProductsResponse>(data['data']);
    }
    if (dataClassName == 'StoreStatus') {
      return deserialize<_irv9jr2a.StoreStatus>(data['data']);
    }
    if (dataClassName == 'StoreSummary') {
      return deserialize<_iwc754dm.StoreSummary>(data['data']);
    }
    if (dataClassName == 'UnikartException') {
      return deserialize<_i626ql9u.UnikartException>(data['data']);
    }
    if (dataClassName == 'UserInfo') {
      return deserialize<_iliwsvmu.UserInfo>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_ir0y0iu6.UserRole>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('unikart', this);
    _iacc.Protocol().registerHostProtocol('unikart', this);
  }

  @override
  String getModuleName() => 'unikart';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
