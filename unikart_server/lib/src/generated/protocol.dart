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
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:unikart_server/src/generated/cart_item_input.dart' as _ilzldhbg;
import 'package:unikart_server/src/generated/location.dart' as _iejmcx8w;
import 'package:unikart_server/src/generated/order_view.dart' as _inbf6llo;
import 'package:unikart_server/src/generated/product.dart' as _irc5m48f;
import 'package:unikart_server/src/generated/store.dart' as _ihqq15kz;
import 'package:unikart_server/src/generated/store_summary.dart' as _ilzt2g1b;
import 'package:unikart_server/src/generated/user_info.dart' as _iwv7uti2;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iqygks5s.AdminStats>,
          _is.getType<_i2j2xfrn.AppUser>,
          _is.getType<_ijeh093g.CartItemInput>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_invpl2ua.Location>,
          _is.getType<_ii2pj1tq.LocationType>,
          _is.getType<_ir1ryoer.Order>,
          _is.getType<_imuez7sb.OrderItem>,
          _is.getType<_i0lf3r7b.OrderItemView>,
          _is.getType<_idpqotwg.OrderStatus>,
          _is.getType<_ix420ulg.OrderView>,
          _is.getType<_i8ctgxfn.Product>,
          _is.getType<_ixrn3cz3.Store>,
          _is.getType<_iddrfd03.StoreProductsResponse>,
          _is.getType<_irv9jr2a.StoreStatus>,
          _is.getType<_iwc754dm.StoreSummary>,
          _is.getType<_i626ql9u.UnikartException>,
          _is.getType<_iliwsvmu.UserInfo>,
          _is.getType<_ir0y0iu6.UserRole>,
          _is.getType<_iqygks5s.AdminStats?>,
          _is.getType<_i2j2xfrn.AppUser?>,
          _is.getType<_ijeh093g.CartItemInput?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_invpl2ua.Location?>,
          _is.getType<_ii2pj1tq.LocationType?>,
          _is.getType<_ir1ryoer.Order?>,
          _is.getType<_imuez7sb.OrderItem?>,
          _is.getType<_i0lf3r7b.OrderItemView?>,
          _is.getType<_idpqotwg.OrderStatus?>,
          _is.getType<_ix420ulg.OrderView?>,
          _is.getType<_i8ctgxfn.Product?>,
          _is.getType<_ixrn3cz3.Store?>,
          _is.getType<_iddrfd03.StoreProductsResponse?>,
          _is.getType<_irv9jr2a.StoreStatus?>,
          _is.getType<_iwc754dm.StoreSummary?>,
          _is.getType<_i626ql9u.UnikartException?>,
          _is.getType<_iliwsvmu.UserInfo?>,
          _is.getType<_ir0y0iu6.UserRole?>,
          _is.getType<List<_i0lf3r7b.OrderItemView>>,
          _is.getType<List<_i8ctgxfn.Product>>,
          _is.getType<List<String>>,
          _is.getType<List<_iwv7uti2.UserInfo>>,
          _is.getType<List<_ilzt2g1b.StoreSummary>>,
          _is.getType<List<_inbf6llo.OrderView>>,
          _is.getType<List<_iejmcx8w.Location>>,
          _is.getType<List<_ihqq15kz.Store>>,
          _is.getType<List<_ilzldhbg.CartItemInput>>,
          _is.getType<List<_irc5m48f.Product>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'locations',
      dartName: 'Location',
      schema: 'public',
      module: 'unikart',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LocationType',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'order_items',
      dartName: 'OrderItem',
      schema: 'public',
      module: 'unikart',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'orderId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'productId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'quantity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'price',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'order_items_fk_0',
          columns: ['orderId'],
          referenceTable: 'orders',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'order_items_fk_1',
          columns: ['productId'],
          referenceTable: 'products',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'order_items_order_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'orderId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'orders',
      dartName: 'Order',
      schema: 'public',
      module: 'unikart',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'storeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'locationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'total',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OrderStatus',
          columnDefault: '\'placed\'',
        ),
        _isp.ColumnDefinition(
          name: 'deliveryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'orders_fk_0',
          columns: ['userId'],
          referenceTable: 'users',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'orders_fk_1',
          columns: ['storeId'],
          referenceTable: 'stores',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'orders_fk_2',
          columns: ['locationId'],
          referenceTable: 'locations',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'orders_fk_3',
          columns: ['deliveryId'],
          referenceTable: 'users',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'orders_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'orders_store_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'orders_delivery_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deliveryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'orders_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'products',
      dartName: 'Product',
      schema: 'public',
      module: 'unikart',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'storeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'price',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'stock',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'products_fk_0',
          columns: ['storeId'],
          referenceTable: 'stores',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'products_store_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'storeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'stores',
      dartName: 'Store',
      schema: 'public',
      module: 'unikart',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StoreStatus',
          columnDefault: '\'pending\'',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'stores_fk_0',
          columns: ['ownerId'],
          referenceTable: 'users',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'stores_owner_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'users',
      dartName: 'AppUser',
      schema: 'public',
      module: 'unikart',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'users_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'users__email__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'users_auth_user_id_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iqygks5s.AdminStats?>()) {
      return (data != null ? _iqygks5s.AdminStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijeh093g.CartItemInput?>()) {
      return (data != null ? _ijeh093g.CartItemInput.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_invpl2ua.Location?>()) {
      return (data != null ? _invpl2ua.Location.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii2pj1tq.LocationType?>()) {
      return (data != null ? _ii2pj1tq.LocationType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir1ryoer.Order?>()) {
      return (data != null ? _ir1ryoer.Order.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imuez7sb.OrderItem?>()) {
      return (data != null ? _imuez7sb.OrderItem.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0lf3r7b.OrderItemView?>()) {
      return (data != null ? _i0lf3r7b.OrderItemView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idpqotwg.OrderStatus?>()) {
      return (data != null ? _idpqotwg.OrderStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ix420ulg.OrderView?>()) {
      return (data != null ? _ix420ulg.OrderView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8ctgxfn.Product?>()) {
      return (data != null ? _i8ctgxfn.Product.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixrn3cz3.Store?>()) {
      return (data != null ? _ixrn3cz3.Store.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iddrfd03.StoreProductsResponse?>()) {
      return (data != null
              ? _iddrfd03.StoreProductsResponse.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_irv9jr2a.StoreStatus?>()) {
      return (data != null ? _irv9jr2a.StoreStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwc754dm.StoreSummary?>()) {
      return (data != null ? _iwc754dm.StoreSummary.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i626ql9u.UnikartException?>()) {
      return (data != null ? _i626ql9u.UnikartException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iliwsvmu.UserInfo?>()) {
      return (data != null ? _iliwsvmu.UserInfo.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir0y0iu6.UserRole?>()) {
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
    if (t == List<_iwv7uti2.UserInfo>) {
      return (data as List)
              .map((e) => deserialize<_iwv7uti2.UserInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_ilzt2g1b.StoreSummary>) {
      return (data as List)
              .map((e) => deserialize<_ilzt2g1b.StoreSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_inbf6llo.OrderView>) {
      return (data as List)
              .map((e) => deserialize<_inbf6llo.OrderView>(e))
              .toList()
          as T;
    }
    if (t == List<_iejmcx8w.Location>) {
      return (data as List)
              .map((e) => deserialize<_iejmcx8w.Location>(e))
              .toList()
          as T;
    }
    if (t == List<_ihqq15kz.Store>) {
      return (data as List).map((e) => deserialize<_ihqq15kz.Store>(e)).toList()
          as T;
    }
    if (t == List<_ilzldhbg.CartItemInput>) {
      return (data as List)
              .map((e) => deserialize<_ilzldhbg.CartItemInput>(e))
              .toList()
          as T;
    }
    if (t == List<_irc5m48f.Product>) {
      return (data as List)
              .map((e) => deserialize<_irc5m48f.Product>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('unikart', this);
    _iacs.Protocol().registerHostProtocol('unikart', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i2j2xfrn.AppUser:
        return _i2j2xfrn.AppUser.t;
      case _invpl2ua.Location:
        return _invpl2ua.Location.t;
      case _ir1ryoer.Order:
        return _ir1ryoer.Order.t;
      case _imuez7sb.OrderItem:
        return _imuez7sb.OrderItem.t;
      case _i8ctgxfn.Product:
        return _i8ctgxfn.Product.t;
      case _ixrn3cz3.Store:
        return _ixrn3cz3.Store.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
