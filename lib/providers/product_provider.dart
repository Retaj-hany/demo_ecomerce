import 'package:demo_ecomerce/models/product_model.dart';
import 'package:demo_ecomerce/service/product_service.dart';
import 'package:flutter/foundation.dart';

class ProductProvider extends ChangeNotifier {
  Products? model;
  Future<void> getProducts() async {
    model = await ProductService.getProducts();
    notifyListeners();
  }
}
