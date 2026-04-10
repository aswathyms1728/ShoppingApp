import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class AppProvider extends ChangeNotifier {
  final Set<String> _wishlistIds = {};
  final List<CartItem> _cartItems = [];

  Set<String> get wishlistIds => _wishlistIds;
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);

  bool isInWishlist(String productId) => _wishlistIds.contains(productId);
  bool isInCart(String productId) => _cartItems.any((item) => item.product.id == productId);

  void toggleWishlist(Product product) {
    if (_wishlistIds.contains(product.id)) {
      _wishlistIds.remove(product.id);
    } else {
      _wishlistIds.add(product.id);
    }
    notifyListeners();
  }

  void removeFromWishlist(String productId) {
    _wishlistIds.remove(productId);
    notifyListeners();
  }

  List<Product> getWishlistProducts(List<Product> allProducts) {
    return allProducts.where((p) => _wishlistIds.contains(p.id)).toList();
  }

  void addToCart(Product product, {String? size, String? color}) {
    final existingIndex = _cartItems.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(CartItem(
        product: product,
        selectedSize: size ?? (product.sizes.isNotEmpty ? product.sizes[0] : 'One Size'),
        selectedColor: color ?? (product.colors.isNotEmpty ? product.colors[0] : 'Default'),
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) { _cartItems[index].quantity++; notifyListeners(); }
  }

  void decrementQuantity(String productId) {
    final index = _cartItems.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (_cartItems[index].quantity > 1) { _cartItems[index].quantity--; }
      else { _cartItems.removeAt(index); }
      notifyListeners();
    }
  }

  double get subtotal => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  double totalAfterDiscount(double discountPercent) {
    if (discountPercent <= 0) return subtotal;
    if (discountPercent >= 100) return 0;
    return subtotal * (1 - discountPercent / 100);
  }

  void clearCart() { _cartItems.clear(); notifyListeners(); }

  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  int get wishlistCount => _wishlistIds.length;
}