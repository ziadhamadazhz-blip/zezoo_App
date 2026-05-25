import 'package:flutter/material.dart';
import 'package:flutter_application_5/comopnents/category_fruits_list.dart';

class CartController {
  static final ValueNotifier<List<CategoryFruitsList>> cartItems = ValueNotifier([]);

  // Adds an item to the cart if not already present
  static void addToCart(CategoryFruitsList item) {
    if (!cartItems.value.contains(item)) {
      cartItems.value = [...cartItems.value, item];
    }
  }

  // Removes an item from the cart
  static void removeFromCart(CategoryFruitsList item) {
    cartItems.value = cartItems.value.where((element) => element != item).toList();
  }
}
