import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shop_now/models/cart_data.dart';
import 'package:shop_now/widgets/CartItem.dart';
import 'package:shop_now/widgets/bottomNavigator.dart';
import 'package:shop_now/widgets/drawer.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<CartData> CartList =[];

  @override
  void initState(){
    super.initState();
    fetchCart();
  }

  Future<void> fetchCart() async{
    final String baseUrl="http://localhost:8080/cart";
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      List<CartData> AllCartList = jsonData.map((item) => CartData.fromJson(item)).toList();

      setState(() {
        CartList = AllCartList;
      });
    } else {
      throw Exception("Failed to load products");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      bottomNavigationBar: BottomNavigator(),
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title:const Text(
          "Cart",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: CartList.length,
          itemBuilder: (context, index){
          return CartItems(card: CartList[index],);
          }
      )
    );
  }
}



