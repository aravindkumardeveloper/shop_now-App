import 'dart:convert';


class ProductData {
  int product_id;
  String product_name;
  String product_description;
  double product_price;
  double product_discount;
  double product_rating;
  String product_category;

  ProductData({
    required this.product_id,
    required this.product_name,
    required this.product_description,
    required this.product_price,
    required this.product_discount,
    required this.product_rating,
    required this.product_category
  });

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
      product_id: json["product_id"],
      product_name: json["product_name"],
      product_description: json["product_description"],
      product_price: json["product_price"],
      product_discount: json['product_discount'],
      product_rating: json["product_rating"],
      product_category: json["product_category"]
  );

  Map<String, dynamic> toJson() => {
    "product_id": product_id,
    "product_name": product_name,
    "product_description": product_description,
    "product_price" : product_price,
    "product_discount": product_discount,
    "product_rating": product_rating,
    "product_category": product_category
  };
}
