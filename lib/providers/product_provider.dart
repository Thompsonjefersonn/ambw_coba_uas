import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductProvider with ChangeNotifier {

  final List<product> _products = [];

  List<product> get products => _products;

  void addProduct(String name, int price) {
    final newProduct = product(
      id: DateTime.now().toString(),
      name: name,
      price: price,
    );
    _products.add(newProduct);
    notifyListeners();
  }

  void deleteProduct(String id ){
    _products.removeWhere((prod) => prod.id == id);
    notifyListeners();
  }


}