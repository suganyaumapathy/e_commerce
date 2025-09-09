import 'package:flutter/material.dart';
import '../models/product.dart';
import 'home_view.dart';
import 'cart_view.dart';
import 'wishlist_view.dart';
import 'loginScreen.dart';

class MainScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String? userPhone;
  final String? userAddress;

  const MainScreen({
    super.key,
    required this.userName,
    required this.userEmail,
    this.userPhone,
    this.userAddress,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Product> _cartItems = [];
  final List<Product> _wishlistItems = [];

  void _addToCart(Product product) {
    if (!_cartItems.contains(product)) {
      setState(() => _cartItems.add(product));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} added to cart')));
    }
  }

  void _removeFromCart(Product product) {
    if (_cartItems.contains(product)) {
      setState(() => _cartItems.remove(product));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} removed from cart')));
    }
  }

  void _addToWishlist(Product product) {
    if (!_wishlistItems.contains(product)) {
      setState(() => _wishlistItems.add(product));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} added to wishlist')));
    }
  }

  void _removeFromWishlist(Product product) {
    if (_wishlistItems.contains(product)) {
      setState(() => _wishlistItems.remove(product));
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.name} removed from wishlist')));
    }
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false);
  }

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeView(
        cartItems: _cartItems,
        wishlistItems: _wishlistItems,
        onAddToCart: _addToCart,
        onAddToWishlist: _addToWishlist,
        userName: widget.userName,
        userEmail: widget.userEmail,
        userPhone: widget.userPhone,
        userAddress: widget.userAddress,
        onLogout: _logout,
      ),
      CartView(
        cartItems: _cartItems,
        onRemoveItem: _removeFromCart,
      ),
      WishlistView(
        wishlistItems: _wishlistItems,
        onRemoveItem: _removeFromWishlist,
      ),
    ];
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Wishlist"),
        ],
      ),
    );
  }
}
