import 'package:demo_ecomerce/models/cart_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<Carts> getCarts() async {
    try{
      SharedPreferences pref = await SharedPreferences.getInstance();
    String? token = await pref.getString("token");
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
    print(response.data);
    return Carts.fromjson(response.data);
    }on DioException catch(ex){
      throw Exception(ex.message);
    }catch(ex){
      throw Exception("Another exception: ${ex.toString()}");
    }
  }

  static Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = await pref.getString("token");
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"productId": productId, "quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      print(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> UpdateCart({
    required int cartId,
    required int quantity,
  }) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = await pref.getString("token");
      Response response = await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
        data: {"cartId": cartId, "quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> deleteCart({required int cartId}) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? token = await pref.getString("token");
      Response response = await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartId",
        data: {"cartId": cartId},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }
}
