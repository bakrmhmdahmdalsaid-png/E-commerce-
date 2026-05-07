import 'package:flutter/material.dart';
import 'product.dart';

class ShopProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(id: '1', name: 'Aura Headphones', price: 149.99, imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=500'),
    Product(id: '2', name: 'Nova Smart Watch', price: 129.90, imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=500'),
    Product(id: '3', name: 'Luro Leather Bag', price: 89.99, imageUrl: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?q=80&w=500'),
    Product(id: '4', name: 'Polaroid Camera', price: 75.00, imageUrl: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?q=80&w=500'),
  ];

  final List<Product> _cartItems = [];

  List<Product> get products => [..._products];
  List<Product> get cartItems => [..._cartItems];
  List<Product> get favoriteItems => _products.where((p) => 

p.isFavorite).toList();

  double get totalCartPrice => _cartItems.fold(0, (sum, item) => sum + item.price);

  void toggleFavorite(String id) {
    final index = _products.indexWhere((p) => p.id == id);
    if (index >= 0) {
      _products[index].isFavorite = !_products[index].isFavorite;
      notifyListeners();
    }
  }

  void addToCart(Product product) {
    _cartItems.add(product);

    notifyListeners();
  }

  void removeFromCart(String id) {
    _cartItems.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}
