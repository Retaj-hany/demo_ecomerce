class ProductModel {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class Products {
  final List<ProductModel> products;

  new({required this.products});
  factory Products.frojson(Map json) {
    final templist = json["data"]
        .map<ProductModel>(
          (item) => ProductModel(
            id: item["id"],
            name: item["name"],
            price: item["price"],
            image: item["image"],
            description: item["description"],
          ),
        ).toList();
    return Products(products: templist);
  }
}
