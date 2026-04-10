import 'package:flutter/material.dart';
import 'coffee.dart';

class CoffeeShop extends ChangeNotifier {
  // coffee for sale list
  final List<Coffee> _shop = [
    // black coffee
    Coffee(
      name: 'Long Black',
      price: '4.10',
      imagePath: 'assets/images/black.png',
    ),
    // espresso
    Coffee(
      name: 'Espresso',
      price: '3.50',
      imagePath: 'assets/images/expresso.png',
    ),
    // iced coffee
    Coffee(
      name: 'Iced Coffee',
      price: '4.40',
      imagePath: 'assets/images/iced-coffee.png',
    ),
    // latte
    Coffee(
      name: 'Latte',
      price: '4.20',
      imagePath: 'assets/images/latte.png',
    ),
  ];

  // user cart
  final List<Coffee> _userCart = [];

  // get coffee list
  List<Coffee> get coffeeShop => _shop;

  // get user cart
  List<Coffee> get userCart => _userCart;

  // add item to cart
  void addItemToCart(Coffee coffee) {
    _userCart.add(coffee);
    notifyListeners();
  }

  // remove item from cart
  void removeItemFromCart(Coffee coffee) {
    _userCart.remove(coffee);
    notifyListeners();
  }
}
