class CartData{
  int id;
  String customer_name;
  String product_name;
  int quantity;
  double sub_total;

  CartData({
    required this.id,
    required this.customer_name,
    required this.product_name,
    required this.quantity,
    required this.sub_total
  });

  factory CartData.fromJson(Map<String, dynamic> json) => CartData(
      id: json["id"],
      customer_name: json["customer_name"],
      product_name: json["product_name"],
      quantity: json["quantity"],
      sub_total: json["sub_total"]
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "customer_name": customer_name,
    "product_name": product_name,
    "quantity" : quantity,
    "sub_total": sub_total
  };
}