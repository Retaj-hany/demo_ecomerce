import 'package:demo_ecomerce/providers/auth_provider.dart';
import 'package:demo_ecomerce/providers/cart_provider.dart';
import 'package:demo_ecomerce/providers/product_provider.dart';
import 'package:demo_ecomerce/screens/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SignupScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
