import 'package:flutter/material.dart';
import '../models/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/cart_bloc.dart';
import '../viewmodels/cart_viewmodel.dart';

class ProductDetailView extends StatelessWidget {
  final Product product;

  const ProductDetailView({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cartViewModel = CartViewModel(context.read<CartBloc>());

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          Image.network(product.images.first),
          SizedBox(height: 16),
          Text(product.name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 18, color: Colors.green)),
          SizedBox(height: 8),
          Text('Rating: ${product.rating}'),
          SizedBox(height: 16),
          Text(product.description),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              cartViewModel.addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Added to cart!')));
            },
            child: Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}
