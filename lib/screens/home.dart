import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shop_now/widgets/ProductCard.dart';
import 'package:shop_now/models/products_data.dart';
import 'package:shop_now/widgets/bottomNavigator.dart';
import '../widgets/drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomeScreen> {
  List<ProductData> productsList = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchProducts();
    });
  }

  Future<void> fetchProducts() async {
    final String baseUrl = "http://10.0.2.2:8080/products";

    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> jsonData = jsonDecode(response.body);
      List<ProductData> products =
      jsonData.map((item) => ProductData.fromJson(item)).toList();

      setState(() {
        productsList = products;
      });
    } else {
      throw Exception("Failed to load products");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      bottomNavigationBar:const BottomNavigator(),
      appBar: AppBar(
        backgroundColor: const Color(0xffc9d5da),
        title: const Text('ShopNow', style: TextStyle(fontWeight: FontWeight.w500,color: Colors.blue,fontSize: 25.0)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20.0),
            child: Icon(Icons.add_shopping_cart),
          ),
        ],
      ),

      body:  Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: productsList.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200, // Each grid card width
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.0,
          ),
          itemBuilder: (context, index) {
            return ProductCard(item: productsList[index]);
          },
        ),
      ),
    );
  }
}
