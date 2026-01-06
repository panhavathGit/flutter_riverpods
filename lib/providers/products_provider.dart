import 'package:learn_riverpod/models/product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


const List<Product> allProducts = [
  Product(id: "001", image: 'assets/chicken_fried.jpg', price: 10, title: 'Chicken Fried'),
  Product(id: "002", image: 'assets/grape.png', price: 5, title: 'Grape'),
  Product(id: "003", image: 'assets/steak.jpg', price: 25, title: 'Steak'),
  Product(id: "004", image: 'assets/steak_plate.jpg', price: 30, title: 'Steak Plate'),
  Product(id: "005", image: 'assets/steak_rose_mary.jpg', price: 35, title: 'Steak Rosemary'),
];

final productProvider = Provider((ref){
  return allProducts;
});

final filteredProvider = Provider((ref){
  return allProducts.where((p) => p.price < 25).toList();
});




