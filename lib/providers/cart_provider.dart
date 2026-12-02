import 'package:demo_ecomerce/models/cart_model.dart';
import 'package:demo_ecomerce/service/cart_service.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  Carts? model;

  Future<void> getCarts() async {
    model = await CartService.getCarts();
    notifyListeners();
  }

  Future<void> addToCarts({
    required int productId,
    required int quantity,
  }) async {
    await CartService.addToCart(productId: productId, quantity: quantity);
    await getCarts();
  }

  Future<void> udateCarts({required int cartId, required int quantity}) async {
    await CartService.UpdateCart(cartId: cartId, quantity: quantity);
    await getCarts();
  }

  Future<void> DeleteCart({required int cartId}) async {
    await CartService.deleteCart(cartId: cartId);
    await getCarts();
  }
}
