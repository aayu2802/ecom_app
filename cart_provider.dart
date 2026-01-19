import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  Map<int, CartItem> get items => _items;

  // ADD TO CART
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  // INCREMENT
  void increment(int productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity++;
      notifyListeners();
    }
  }

  // DECREMENT
  void decrement(int productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items[productId]!.quantity--;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // ✅ REMOVE (THIS FIXES YOUR ERROR)
  void remove(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // TOTAL AMOUNT
  double get total {
    double sum = 0;
    for (var item in _items.values) {
      sum += item.product.price * item.quantity;
    }
    return sum;
  }
}
