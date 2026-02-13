import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  // list of items on sale
  final List _shopItems = const [
    // [ itemName, itemPrice, imagePath, color ]
    [
      "Double-Double Meal",
      "6.70",
      "lib/images/double-double.png",
      Colors.green
    ],
    [
      "CheeseBurger Meal",
      "5.65",
      "lib/images/cheeseburger-meal.png",
      Colors.yellow
    ],
    ["Hamburger Meal", "5.35", "lib/images/hamburger-meal.png", Colors.brown],
    ["Fresh Fries", "1.60", "lib/images/fries.png", Colors.blue],
  ];

  // list of cart items
  List _cartItems = [];

  get cartItems => _cartItems;

  get shopItems => _shopItems;

  // add item to cart
  void addItemToCart(int index) {
    _cartItems.add(_shopItems[index]);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  // calculate total price
  String calculateTotal() {
    double totalPrice = 0;
    for (int i = 0; i < cartItems.length; i++) {
      totalPrice += double.parse(cartItems[i][1]);
    }
    return totalPrice.toStringAsFixed(2);
  }
}
