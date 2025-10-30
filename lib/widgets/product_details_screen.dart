import 'package:flutter/material.dart';
import 'package:shop_now/models/products_data.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductData product;

  const ProductDetailsScreen({Key? key, required this.product})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.product_name),
        backgroundColor: const Color(0xffc9d5da),
        actions: [
          Padding(
            padding: const EdgeInsets.all(9.0),
            child: Icon(Icons.favorite, size: 40.0, ),
          )
        ],
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(bottom: 10.0),
        height: 60.0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextButton(style: TextButton.styleFrom(
            backgroundColor: Colors.red,
          ),
              onPressed:(){
            Navigator.pop(context);
          },
              child: Text("Back",style: TextStyle(color: Colors.white,fontSize: 22.0),)),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(color: Colors.blueGrey,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width*0.9,
                    height: 200.0,decoration: BoxDecoration(

                  ),
                    child: Image.asset('assets/images/honey.jpg', height: 150),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.product_name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Category: ${product.product_category}",
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Description:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.product_description,
                    style: const TextStyle(fontSize: 16, height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Price: ₹${product.product_price}",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Discount: ${product.product_discount}%",
                    style: const TextStyle(fontSize: 16, color: Colors.orange),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Rating: ⭐ ${product.product_rating}",
                    style: const TextStyle(fontSize: 16, color: Colors.blue),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(35),
                      color: Colors.yellow,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(onPressed: (){

                        }, child: Text("Add to Cart",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20.0,
                            fontFamily: 'MyCustomFont'
                          ),
                        )),
                      ],
                    ),
                  )
                ],
              ),
            )
              ],
            )
      ),
    );
  }
}
