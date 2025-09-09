import 'package:flutter/material.dart';
import '../models/product.dart';

class SearchView extends StatefulWidget {
  final List<Product> allProducts;
  final List<Product> cartItems;
  final List<Product> wishlistItems;
  final Function(Product) onAddToCart;
  final Function(Product) onAddToWishlist;

  const SearchView({
    super.key,
    required this.allProducts,
    required this.cartItems,
    required this.wishlistItems,
    required this.onAddToCart,
    required this.onAddToWishlist,
  });

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  List<Product> _filteredProducts = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredProducts = widget.allProducts;
  }

  void _updateSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _filteredProducts = widget.allProducts
          .where((product) =>
              product.name.toLowerCase().contains(_searchQuery))
          .toList();
    });
  }

  void _handleAddToCart(Product product) {
    if (!widget.cartItems.contains(product)) {
      widget.onAddToCart(product);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${product.name} added to cart')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} already in cart')));
    }
  }

  void _handleAddToWishlist(Product product) {
    if (!widget.wishlistItems.contains(product)) {
      widget.onAddToWishlist(product);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} added to wishlist')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} already in wishlist')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search products...',
            border: InputBorder.none,
          ),
          onChanged: _updateSearch,
        ),
      ),
      body: _filteredProducts.isEmpty
          ? const Center(child: Text('No products found'))
          : ListView.builder(
              itemCount: _filteredProducts.length,
              itemBuilder: (context, index) {
                final product = _filteredProducts[index];
                final inCart = widget.cartItems.contains(product);
                final inWishlist = widget.wishlistItems.contains(product);
                return ListTile(
                  leading: Image.network(product.images.first,
                      width: 60, height: 60, fit: BoxFit.cover),
                  title: Text(product.name),
                  subtitle: Text('₹${product.price.toStringAsFixed(2)}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          inCart ? Icons.shopping_cart : Icons.add_shopping_cart,
                          color: Colors.green,
                        ),
                        onPressed: () => _handleAddToCart(product),
                      ),
                      IconButton(
                        icon: Icon(
                          inWishlist ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        onPressed: () => _handleAddToWishlist(product),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
