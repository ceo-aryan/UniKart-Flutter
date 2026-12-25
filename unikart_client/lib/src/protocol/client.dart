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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:unikart_client/src/protocol/admin_stats.dart' as _i5uff116;
import 'package:unikart_client/src/protocol/cart_item_input.dart' as _i9mko1t7;
import 'package:unikart_client/src/protocol/greetings/greeting.dart'
    as _ibumxq4y;
import 'package:unikart_client/src/protocol/location.dart' as _i80n4s7a;
import 'package:unikart_client/src/protocol/location_type.dart' as _ijet8h3g;
import 'package:unikart_client/src/protocol/order_status.dart' as _ix05eru9;
import 'package:unikart_client/src/protocol/order_view.dart' as _igjnrmn9;
import 'package:unikart_client/src/protocol/product.dart' as _iai7y1mi;
import 'package:unikart_client/src/protocol/store.dart' as _ifz4c5nt;
import 'package:unikart_client/src/protocol/store_products_response.dart'
    as _ib6prszc;
import 'package:unikart_client/src/protocol/store_status.dart' as _i7n8ub15;
import 'package:unikart_client/src/protocol/store_summary.dart' as _i7akvnr7;
import 'package:unikart_client/src/protocol/user_info.dart' as _i0v3azmy;
import 'package:unikart_client/src/protocol/user_role.dart' as _ix64ehce;
import 'protocol.dart' as _il2as5qe;

/// Exposes email + password authentication endpoints (login, registration with
/// email verification code, and password reset).
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Admin-only endpoints for overview stats, accounts, stores, orders, and locations.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// Returns overview dashboard statistics.
  _ida.Future<_i5uff116.AdminStats> getStats() =>
      caller.callServerEndpoint<_i5uff116.AdminStats>(
        'admin',
        'getStats',
        {},
      );

  /// Lists all users ordered by role then name.
  _ida.Future<List<_i0v3azmy.UserInfo>> listUsers() =>
      caller.callServerEndpoint<List<_i0v3azmy.UserInfo>>(
        'admin',
        'listUsers',
        {},
      );

  /// Creates a storekeeper (with an approved store) or a delivery account.
  _ida.Future<_i0v3azmy.UserInfo> createUser(
    String name,
    String email,
    String password,
    _ix64ehce.UserRole role, {
    String? storeName,
    String? storeLocation,
  }) => caller.callServerEndpoint<_i0v3azmy.UserInfo>(
    'admin',
    'createUser',
    {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
      'storeName': storeName,
      'storeLocation': storeLocation,
    },
  );

  /// Deletes a non-admin user if they have no orders or stores linked.
  _ida.Future<void> deleteUser(int userId) => caller.callServerEndpoint<void>(
    'admin',
    'deleteUser',
    {'userId': userId},
  );

  /// Lists all stores (approved and pending/suspended) with owner & counts.
  _ida.Future<List<_i7akvnr7.StoreSummary>> listStores() =>
      caller.callServerEndpoint<List<_i7akvnr7.StoreSummary>>(
        'admin',
        'listStores',
        {},
      );

  /// Approves or suspends a store.
  _ida.Future<_ifz4c5nt.Store> updateStoreStatus(
    int storeId,
    _i7n8ub15.StoreStatus status,
  ) => caller.callServerEndpoint<_ifz4c5nt.Store>(
    'admin',
    'updateStoreStatus',
    {
      'storeId': storeId,
      'status': status,
    },
  );

  /// Deletes a store and its products if it has no order history.
  _ida.Future<void> deleteStore(int storeId) => caller.callServerEndpoint<void>(
    'admin',
    'deleteStore',
    {'storeId': storeId},
  );

  /// Returns the latest 200 orders across all stores for admin monitoring.
  _ida.Future<List<_igjnrmn9.OrderView>> listOrders() =>
      caller.callServerEndpoint<List<_igjnrmn9.OrderView>>(
        'admin',
        'listOrders',
        {},
      );

  /// Lists all campus delivery locations.
  _ida.Future<List<_i80n4s7a.Location>> listLocations() =>
      caller.callServerEndpoint<List<_i80n4s7a.Location>>(
        'admin',
        'listLocations',
        {},
      );

  /// Adds a predefined campus delivery location.
  _ida.Future<_i80n4s7a.Location> addLocation(
    String name,
    _ijet8h3g.LocationType type,
  ) => caller.callServerEndpoint<_i80n4s7a.Location>(
    'admin',
    'addLocation',
    {
      'name': name,
      'type': type,
    },
  );

  /// Deletes a campus delivery location if no existing orders reference it.
  _ida.Future<void> deleteLocation(int locationId) =>
      caller.callServerEndpoint<void>(
        'admin',
        'deleteLocation',
        {'locationId': locationId},
      );
}

/// Endpoints for reading and updating the signed-in user's UniKart profile.
/// {@category Endpoint}
class EndpointAuthInfo extends _isc.EndpointRef {
  EndpointAuthInfo(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'authInfo';

  /// Returns the currently authenticated user's profile and role.
  _ida.Future<_i0v3azmy.UserInfo> me() =>
      caller.callServerEndpoint<_i0v3azmy.UserInfo>(
        'authInfo',
        'me',
        {},
      );

  /// Updates the signed-in user's display name (2 to 60 characters).
  _ida.Future<_i0v3azmy.UserInfo> updateMyName(String name) =>
      caller.callServerEndpoint<_i0v3azmy.UserInfo>(
        'authInfo',
        'updateMyName',
        {'name': name},
      );
}

/// Public store and product browsing endpoints (no login required).
/// {@category Endpoint}
class EndpointCatalog extends _isc.EndpointRef {
  EndpointCatalog(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'catalog';

  /// Returns all approved campus stores ordered alphabetically.
  _ida.Future<List<_ifz4c5nt.Store>> getStores() =>
      caller.callServerEndpoint<List<_ifz4c5nt.Store>>(
        'catalog',
        'getStores',
        {},
      );

  /// Returns an approved store's products (with optional search & category filter)
  /// plus the distinct list of categories sold by that store.
  _ida.Future<_ib6prszc.StoreProductsResponse> getStoreProducts(
    int storeId, {
    String? search,
    String? category,
  }) => caller.callServerEndpoint<_ib6prszc.StoreProductsResponse>(
    'catalog',
    'getStoreProducts',
    {
      'storeId': storeId,
      'search': search,
      'category': category,
    },
  );
}

/// Delivery-staff endpoints for viewing, claiming, and completing deliveries.
/// {@category Endpoint}
class EndpointDelivery extends _isc.EndpointRef {
  EndpointDelivery(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'delivery';

  /// Returns ready orders that have not been claimed by any delivery person.
  _ida.Future<List<_igjnrmn9.OrderView>> availableOrders() =>
      caller.callServerEndpoint<List<_igjnrmn9.OrderView>>(
        'delivery',
        'availableOrders',
        {},
      );

  /// Returns orders assigned to the signed-in delivery person (active and done).
  _ida.Future<List<_igjnrmn9.OrderView>> myDeliveries() =>
      caller.callServerEndpoint<List<_igjnrmn9.OrderView>>(
        'delivery',
        'myDeliveries',
        {},
      );

  /// Claims a ready order atomically so only one delivery person can pick it up.
  _ida.Future<_igjnrmn9.OrderView> pickupOrder(int orderId) =>
      caller.callServerEndpoint<_igjnrmn9.OrderView>(
        'delivery',
        'pickupOrder',
        {'orderId': orderId},
      );

  /// Marks an order assigned to the signed-in delivery person as delivered.
  _ida.Future<_igjnrmn9.OrderView> deliverOrder(int orderId) =>
      caller.callServerEndpoint<_igjnrmn9.OrderView>(
        'delivery',
        'deliverOrder',
        {'orderId': orderId},
      );
}

/// Customer location and ordering endpoints.
/// {@category Endpoint}
class EndpointOrder extends _isc.EndpointRef {
  EndpointOrder(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'order';

  /// Returns predefined campus delivery locations for checkout.
  _ida.Future<List<_i80n4s7a.Location>> getLocations() =>
      caller.callServerEndpoint<List<_i80n4s7a.Location>>(
        'order',
        'getLocations',
        {},
      );

  /// Places an order inside a single database transaction.
  ///
  /// The client sends only product ids and quantities. Prices and totals are
  /// always calculated from the database. Product rows are locked with
  /// `FOR UPDATE` in sorted id order to prevent overselling under concurrency.
  _ida.Future<_igjnrmn9.OrderView> placeOrder(
    int storeId,
    int locationId,
    List<_i9mko1t7.CartItemInput> items,
  ) => caller.callServerEndpoint<_igjnrmn9.OrderView>(
    'order',
    'placeOrder',
    {
      'storeId': storeId,
      'locationId': locationId,
      'items': items,
    },
  );

  /// Returns the signed-in customer's orders, newest first.
  _ida.Future<List<_igjnrmn9.OrderView>> myOrders() =>
      caller.callServerEndpoint<List<_igjnrmn9.OrderView>>(
        'order',
        'myOrders',
        {},
      );
}

/// Storekeeper-only endpoints for managing their own store's orders and stock.
/// {@category Endpoint}
class EndpointStore extends _isc.EndpointRef {
  EndpointStore(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'store';

  /// Returns the store owned by the signed-in storekeeper.
  _ida.Future<_ifz4c5nt.Store> myStore() =>
      caller.callServerEndpoint<_ifz4c5nt.Store>(
        'store',
        'myStore',
        {},
      );

  /// Returns all orders for the storekeeper's store, newest first.
  _ida.Future<List<_igjnrmn9.OrderView>> getOrders() =>
      caller.callServerEndpoint<List<_igjnrmn9.OrderView>>(
        'store',
        'getOrders',
        {},
      );

  /// Updates an order's status for the storekeeper's own store.
  ///
  /// Rejecting an order restores all item quantities back to product stock
  /// inside the same database transaction.
  _ida.Future<_igjnrmn9.OrderView> updateOrderStatus(
    int orderId,
    _ix05eru9.OrderStatus newStatus,
  ) => caller.callServerEndpoint<_igjnrmn9.OrderView>(
    'store',
    'updateOrderStatus',
    {
      'orderId': orderId,
      'newStatus': newStatus,
    },
  );

  /// Lists all products belonging to the storekeeper's store.
  _ida.Future<List<_iai7y1mi.Product>> getProducts() =>
      caller.callServerEndpoint<List<_iai7y1mi.Product>>(
        'store',
        'getProducts',
        {},
      );

  /// Adds a new product to the storekeeper's store.
  _ida.Future<_iai7y1mi.Product> addProduct(
    String name,
    String category,
    double price,
    int stock,
  ) => caller.callServerEndpoint<_iai7y1mi.Product>(
    'store',
    'addProduct',
    {
      'name': name,
      'category': category,
      'price': price,
      'stock': stock,
    },
  );

  /// Updates price and stock for a product owned by the storekeeper's store.
  _ida.Future<_iai7y1mi.Product> updateProduct(
    int productId,
    double price,
    int stock,
  ) => caller.callServerEndpoint<_iai7y1mi.Product>(
    'store',
    'updateProduct',
    {
      'productId': productId,
      'price': price,
      'stock': stock,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ibumxq4y.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ibumxq4y.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointAuthInfo authInfo = EndpointAuthInfo(this);

  late final EndpointCatalog catalog = EndpointCatalog(this);

  late final EndpointDelivery delivery = EndpointDelivery(this);

  late final EndpointOrder order = EndpointOrder(this);

  late final EndpointStore store = EndpointStore(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'authInfo': authInfo,
    'catalog': catalog,
    'delivery': delivery,
    'order': order,
    'store': store,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
