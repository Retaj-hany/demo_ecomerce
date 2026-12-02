import 'package:demo_ecomerce/providers/product_provider.dart';
import 'package:demo_ecomerce/screens/cart_screen.dart';
import 'package:demo_ecomerce/widgets/custom_product.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Icon(Icons.shopping_cart, size: 35),
          ),
        ],
        centerTitle: true,
        title: Text(
          "Shopping",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 35,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 244, 142, 205),
      ),

      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final data = value.model?.products;
          if (value.model == null) {
            value.getProducts();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) =>
                  CustomProduct(model: data[index]),
              itemCount: data!.length,
            );
          }
        },
      ),
    );
  }
}
