import 'package:demo_ecomerce/models/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> SignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "phone": phone,
        },
      );
      return AuthModel.fromjson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<AuthModel> Login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );
      AuthModel model = AuthModel.fromjson(response.data);
      SharedPreferences pref = await SharedPreferences.getInstance();
      await pref.setString("token", model.data!["token"]);
      return model;
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }
}
