import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Public store and product browsing endpoints (no login required).
class CatalogEndpoint extends Endpoint {
  /// Returns all approved campus stores ordered alphabetically.
  Future<List<Store>> getStores(Session session) async {
    return Store.db.find(
      session,
      where: (t) => t.status.equals(StoreStatus.approved),
      orderBy: (t) => t.name,
    );
  }

  /// Returns an approved store's products (with optional search & category filter)
  /// plus the distinct list of categories sold by that store.
  Future<StoreProductsResponse> getStoreProducts(
    Session session,
    int storeId, {
    String? search,
    String? category,
  }) async {
    final store = await Store.db.findFirstRow(
      session,
      where: (t) =>
          t.id.equals(storeId) & t.status.equals(StoreStatus.approved),
    );
    if (store == null) {
      throw UnikartException(message: 'Store not found', code: 404);
    }

    final cleanSearch = (search ?? '').trim();
    final cleanCategory = (category ?? '').trim();

    final products = await Product.db.find(
      session,
      where: (t) {
        var expr = t.storeId.equals(storeId);
        if (cleanSearch.isNotEmpty) {
          expr &= t.name.ilike('%$cleanSearch%');
        }
        if (cleanCategory.isNotEmpty) {
          expr &= t.category.equals(cleanCategory);
        }
        return expr;
      },
      orderBy: (t) => t.name,
    );

    final allStoreProducts = await Product.db.find(
      session,
      where: (t) => t.storeId.equals(storeId),
      orderBy: (t) => t.category,
    );
    final categories = allStoreProducts.map((p) => p.category).toSet().toList()
      ..sort();

    return StoreProductsResponse(
      store: store,
      products: products,
      categories: categories,
    );
  }
}
