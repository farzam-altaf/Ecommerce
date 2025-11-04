import '../models/product.dart';

class WishlistService {
  static final WishlistService _instance = WishlistService._internal();
  factory WishlistService() => _instance;
  WishlistService._internal();

  final Set<String> _wishlist = {};

  Set<String> get wishlist => _wishlist;

  bool isInWishlist(Product product) {
    return _wishlist.contains(product.id);
  }

  void toggleWishlist(Product product) {
    if (_wishlist.contains(product.id)) {
      _wishlist.remove(product.id);
    } else {
      _wishlist.add(product.id);
    }
  }

  List<Product> getWishlistProducts(List<Product> allProducts) {
    return allProducts.where((product) => _wishlist.contains(product.id)).toList();
  }

  void clearWishlist() {
    _wishlist.clear();
  }
}
