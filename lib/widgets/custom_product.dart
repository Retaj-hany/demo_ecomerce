import 'package:demo_ecomerce/models/product_model.dart';
import 'package:demo_ecomerce/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CustomProduct extends StatelessWidget {
  CustomProduct({super.key, required this.model});
  ProductModel model;

  @override
  Widget build(BuildContext context) {
    final objectprovider = context.read<CartProvider>();

    return Container(
      width: 100,
      height: 200,
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: .circular(20)),
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Image.network(
              width: 200,
              height: 150,
              model.image,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image),
            ),
            SizedBox(height: 8),
            Text(model.name, style: TextStyle(fontWeight: .bold, fontSize: 16)),
            SizedBox(height: 8),
            Text(
              model.description,
              style: TextStyle(fontWeight: .w400, fontSize: 12),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                Text("\$ ${model.price}", style: TextStyle(fontWeight: .bold)),
                SizedBox(width: 100),
                FilledButton.icon(
                  onPressed: () async {
                    await objectprovider.addToCarts(
                      productId: model.id,
                      quantity: 1,
                    );
                  },
                  label: Icon(Icons.add_shopping_cart),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
