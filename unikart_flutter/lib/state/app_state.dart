import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:unikart_client/unikart_client.dart';

import '../client.dart';

/// Single line item stored in the customer's cart.
class CartEntry {
  CartEntry({
    required this.productId,
    required this.name,
    required this.price,
    required this.stock,
    this.quantity = 1,
  });

  final int productId;
  final String name;
  final double price;
  final int stock;
  int quantity;
}

/// Holds authentication state and the customer's single-store shopping cart.
class AppState extends ChangeNotifier {
  AppState() {
    client.auth.authInfoListenable.addListener(_onAuthChanged);
  }

  UserInfo? _currentUser;
  bool _loadingUser = false;
  String? _authError;

  // Remembers which store a guest tapped "Add to cart" on before logging in.
  int? pendingStoreId;

  // Cart state (one store per cart).
  int? cartStoreId;
  String cartStoreName = '';
  final List<CartEntry> cartItems = [];

  UserInfo? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get loadingUser => _loadingUser;
  String? get authError => _authError;

  int get cartCount => cartItems.fold(0, (sum, i) => sum + i.quantity);
  double get cartTotal =>
      cartItems.fold(0.0, (sum, i) => sum + (i.price * i.quantity));

  void _onAuthChanged() {
    if (!client.auth.isAuthenticated) {
      _currentUser = null;
      _authError = null;
      notifyListeners();
    } else {
      refreshUser();
    }
  }

  Future<UserInfo?> refreshUser() async {
    if (!client.auth.isAuthenticated) {
      _currentUser = null;
      _authError = null;
      notifyListeners();
      return null;
    }

    _loadingUser = true;
    _authError = null;
    notifyListeners();
    try {
      final info = await client.authInfo.me();
      _currentUser = info;
      return info;
    } catch (e) {
      _authError = e.toString();
      _currentUser = null;
      return null;
    } finally {
      _loadingUser = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await client.auth.signOutDevice();
    _currentUser = null;
    _authError = null;
    clearCart();
    notifyListeners();
  }

  bool needsStoreSwitch(int storeId) {
    return cartItems.isNotEmpty && cartStoreId != storeId;
  }

  /// Adds a product to the cart. Returns an error message if capped, else null.
  String? addToCart({
    required Store store,
    required Product product,
    bool replaceExistingStore = false,
  }) {
    if (replaceExistingStore && cartStoreId != store.id) {
      cartItems.clear();
    }

    cartStoreId = store.id;
    cartStoreName = store.name;

    final existing = cartItems.where((i) => i.productId == product.id).toList();
    if (existing.isNotEmpty) {
      final item = existing.first;
      if (item.quantity >= product.stock) {
        return 'No more stock available for this item';
      }
      if (item.quantity >= 100) {
        return 'Maximum quantity is 100 per item';
      }
      item.quantity++;
    } else {
      if (product.stock <= 0) return 'This item is out of stock';
      cartItems.add(
        CartEntry(
          productId: product.id!,
          name: product.name,
          price: product.price,
          stock: product.stock,
        ),
      );
    }
    notifyListeners();
    return null;
  }

  void incrementItem(int productId) {
    final idx = cartItems.indexWhere((i) => i.productId == productId);
    if (idx == -1) return;
    final item = cartItems[idx];
    if (item.quantity < item.stock && item.quantity < 100) {
      item.quantity++;
      notifyListeners();
    }
  }

  void decrementItem(int productId) {
    final idx = cartItems.indexWhere((i) => i.productId == productId);
    if (idx == -1) return;
    cartItems[idx].quantity--;
    if (cartItems[idx].quantity <= 0) {
      cartItems.removeAt(idx);
    }
    if (cartItems.isEmpty) {
      cartStoreId = null;
      cartStoreName = '';
    }
    notifyListeners();
  }

  void removeItem(int productId) {
    cartItems.removeWhere((i) => i.productId == productId);
    if (cartItems.isEmpty) {
      cartStoreId = null;
      cartStoreName = '';
    }
    notifyListeners();
  }

  void clearCart() {
    cartItems.clear();
    cartStoreId = null;
    cartStoreName = '';
    notifyListeners();
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }
}
