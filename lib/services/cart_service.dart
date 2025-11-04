import '../models/product.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  final Map<Product, int> _cartItems = {};

  List<Product> get cartItems => _cartItems.keys.toList();

  void addToCart(Product product) {
    if (_cartItems.containsKey(product)) {
      _cartItems[product] = _cartItems[product]! + 1;
    } else {
      _cartItems[product] = 1;
    }
  }

  void removeFromCart(Product product) {
    _cartItems.remove(product);
  }

  void clearCart() {
    _cartItems.clear();
  }

  int getQuantity(Product product) {
    return _cartItems[product] ?? 0;
  }

  void increaseQuantity(Product product) {
    if (_cartItems.containsKey(product)) {
      _cartItems[product] = _cartItems[product]! + 1;
    }
  }

  void decreaseQuantity(Product product) {
    if (_cartItems.containsKey(product) && _cartItems[product]! > 1) {
      _cartItems[product] = _cartItems[product]! - 1;
    }
  }

  double get totalPrice {
    double total = 0;
    _cartItems.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }

  int get totalItems {
    int total = 0;
    _cartItems.forEach((product, quantity) {
      total += quantity;
    });
    return total;
  }
}
