class CartModel {
  final int id;
  final int productId;
  final String name;
  final num price;
  final String image;
  final int quantity;

  new({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });
}

class Carts {
  final List<CartModel> carts;

  new({required this.carts});
  factory Carts.fromjson(Map json) {
    final templist = json["data"]
        .map<CartModel>(
          (cart) => CartModel(
            id: cart["id"],
            productId: cart["productId"],
            name: cart["productName"],
            price: cart["price"],
            image: cart["image"],
            quantity: cart["quantity"],
          ),
        )
        .toList();
    return Carts(carts: templist);
  }
}
