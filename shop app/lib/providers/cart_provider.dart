import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
// for the change notifier provider
// to manage state across the app
  final List<Map<String, dynamic>> cart = [];

  void addProduct(Map<String, dynamic> product) {
    cart.add(product);
    notifyListeners();                                                    
  }

  void removeProduct(Map<String, dynamic> product) {
    cart.remove(product);
    notifyListeners();
  }
}
