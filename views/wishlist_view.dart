import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistView extends StatefulWidget {
  final List<Product> wishlistItems;
  final Function(Product) onRemoveItem;

  const WishlistView({
    required this.wishlistItems,
    required this.onRemoveItem,
    super.key,
  });

  @override
  State<WishlistView> createState() => _WishlistViewState();
}

class _WishlistViewState extends State<WishlistView> {
  late List<Product> _wishlistItems;

  @override
  void initState() {
    super.initState();
    _wishlistItems = List<Product>.from(widget.wishlistItems);
  }

  void _removeItem(Product product) {
    widget.onRemoveItem(product);
    setState(() {
      _wishlistItems.remove(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} removed from wishlist')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: _wishlistItems.isEmpty
          ? const Center(child: Text('Your wishlist is empty'))
          : ListView.builder(
              itemCount: _wishlistItems.length,
              itemBuilder: (_, index) {
                final product = _wishlistItems[index];
                return ListTile(
                  leading: Image.network(
                    product.images.first,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product.name),
                  subtitle: Text('₹${product.price.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _removeItem(product),
                  ),
                );
              },
            ),
    );
  }
}
