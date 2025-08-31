import 'package:flutter/material.dart';
import 'package:shoe_shop/models/shoe.dart';

class Cart extends ChangeNotifier {
  //list of shoe
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Puma',
      price: '235',
      description: 'The forward-thinking design of his latest signature shoe',
      imagePath: 'assets/images/shoe1.png',
    ),
    Shoe(
      name: 'Nike',
      price: '156',
      description: 'A shoe for selected people',
      imagePath: 'assets/images/shoe2.png',
    ),
    Shoe(
      name: 'Addidas',
      price: '190',
      description: 'The best in business premium look',
      imagePath: 'assets/images/shoe3.png',
    ),
    Shoe(
      name: 'Air Jordan',
      price: '235',
      description: 'A product of elite shoes',
      imagePath: 'assets/images/shoe4.png',
    ),
  ];

  //list of items in user cart
  List<Shoe> userCart = [];

  //get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  //get Cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  //add items to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  //remove item from cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
