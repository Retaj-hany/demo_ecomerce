import 'package:demo_ecomerce/models/cart_model.dart';
import 'package:demo_ecomerce/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCart extends StatelessWidget {
  CustomCart({super.key, required this.model});
  CartModel model;

  @override
  Widget build(BuildContext context) {
    final objectprovider = context.read<CartProvider>();
    return Card(
      elevation: 10,
      shape: OutlineInputBorder(borderRadius: .circular(30)),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: .circular(20),
          child: Image.network(
            model.image,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.broken_image),
          ),
        ),
        title: Text(
          model.name,
          style: TextStyle(fontWeight: .bold, fontSize: 14),
        ),
        subtitle: Text(
          "\$ ${model.price}",
          style: TextStyle(
            fontWeight: .bold,
            color: const Color.fromARGB(255, 2, 84, 227),
          ),
        ),
        trailing: Row(
          mainAxisSize: .min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: .min,
                children: [
                  IconButton(
                    onPressed: () async{
                      if (model.quantity > 1) {
                        await objectprovider.udateCarts(
                          quantity: model.quantity - 1,
                          cartId: model.id,
                        );
                        await objectprovider.getCarts();
                      }
                    },
                    icon: Icon(Icons.remove, size: 16),
                  ),
                  Text(
                    "${model.quantity}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  IconButton(
                    onPressed: () async {
                      await objectprovider.udateCarts(
                        quantity: model.quantity + 1,
                        cartId: model.id,
                      );
                      await objectprovider.getCarts();
                    },
                    icon: const Icon(Icons.add, size: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 4),
            IconButton(
              onPressed: () {
                objectprovider.DeleteCart(cartId: model.id);
              },
              icon: Icon(Icons.delete_outline, color: Colors.red, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
