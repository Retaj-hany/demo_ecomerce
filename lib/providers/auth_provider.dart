import 'package:demo_ecomerce/models/auth_model.dart';
import 'package:demo_ecomerce/service/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier
{
  AuthModel? model;
  Future<bool>SignUp({required String name,required String email,required String password,required String phone})async{
    final temp = await AuthService.SignUp(name: name, email: email, password: password, phone: phone);
    model=temp;
    return temp.status;
  }

   Future<bool>Login({required String email,required String password})async{
    final temp = await AuthService.Login( email: email, password: password);
    model=temp;
    return temp.status;
  }
}