import 'package:flutter/material.dart';
import 'package:shop_now/models/cart_data.dart';
class CartItems extends StatefulWidget {
  final CartData card;

  const CartItems({required this.card});
  @override
  State<CartItems> createState() => _CartItemsState();
}

class _CartItemsState extends State<CartItems> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      width: MediaQuery.of(context).size.width*0.9,
      decoration: BoxDecoration(
        color: Color(0xff98c6d9)
      ),
    );
  }
}
