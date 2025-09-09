import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/cart_bloc.dart';
import '../bloc/cart_event.dart';

class CartItemTile extends StatelessWidget {
  final Product product;

  const CartItemTile({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(product.images.first, width: 50, height: 50, fit: BoxFit.cover),
      title: Text(product.name),
      subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
      trailing: IconButton(
        icon: Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          context.read<CartBloc>().add(RemoveFromCart(product));
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Removed from cart')));
        },
      ),
    );
  }
}
