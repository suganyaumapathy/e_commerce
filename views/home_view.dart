import 'package:flutter/material.dart';
import '../models/product.dart';
import '../repository/product_repository.dart';
import '../widgets/category_card.dart';
import 'profile_view.dart';
import 'settings_view.dart';
import 'search_view.dart';

class HomeView extends StatefulWidget {
  final List<Product> cartItems;
  final List<Product> wishlistItems;
  final Function(Product) onAddToCart;
  final Function(Product) onAddToWishlist;

  final String userName;
  final String userEmail;
  final String? userPhone;
  final String? userAddress;

  final VoidCallback onLogout;

  const HomeView({
    super.key,
    required this.cartItems,
    required this.wishlistItems,
    required this.onAddToCart,
    required this.onAddToWishlist,
    required this.userName,
    required this.userEmail,
    this.userPhone,
    this.userAddress,
    required this.onLogout,
  });

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ProductRepository repository = ProductRepository();
  List<Product> _allProducts = [];

  final List<Map<String, dynamic>> categories = [
    {"name": "Men", "icon": Icons.man, "color": Colors.purple.shade100},
    {"name": "Women", "icon": Icons.woman, "color": Colors.pink.shade100},
    {"name": "Bags", "icon": Icons.shopping_bag, "color": Colors.blue.shade100},
    {"name": "Electronics", "icon": Icons.headphones, "color": Colors.green.shade100},
  ];

  @override
  void initState() {
    super.initState();
    repository.fetchProducts().then((products) {
      setState(() {
        _allProducts = products;
      });
    });
  }

  Drawer _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(widget.userName),
            accountEmail: Text(widget.userEmail),
            currentAccountPicture: const CircleAvatar(
              backgroundImage:
                  NetworkImage('https://randomuser.me/api/portraits/men/1.jpg'),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('My Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileView(
                    userName: widget.userName,
                    userEmail: widget.userEmail,
                    userPhone: widget.userPhone,
                    userAddress: widget.userAddress,
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SettingsView()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              widget.onLogout();
            },
          ),
        ],
      ),
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 2)));
  }

  void _handleAddToCart(Product product) {
    if (!widget.cartItems.contains(product)) {
      widget.onAddToCart(product);
      _showSnackbar('${product.name} added to cart');
    } else {
      _showSnackbar('${product.name} already in cart');
    }
  }

  void _handleAddToWishlist(Product product) {
    if (!widget.wishlistItems.contains(product)) {
      widget.onAddToWishlist(product);
      _showSnackbar('${product.name} added to wishlist');
    } else {
      _showSnackbar('${product.name} already in wishlist');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openDrawer()),
        ),
        title: const Text(
          "Home",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Notifications"),
                  content: const Text("No notifications."),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("OK"))
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SearchView(
                      allProducts: _allProducts,
                      cartItems: widget.cartItems,
                      wishlistItems: widget.wishlistItems,
                      onAddToCart: widget.onAddToCart,
                      onAddToWishlist: widget.onAddToWishlist,
                    ),
                  ),
                );
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16)),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Expanded(
                        child: Text("Search for products...",
                            style: TextStyle(color: Colors.grey))),
                    Icon(Icons.tune_rounded, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            _categorySection(),
            const SizedBox(height: 18),
            Expanded(child: _productListSection()),
          ],
        ),
      ),
    );
  }

  Widget _categorySection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Explore Categories",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            TextButton(onPressed: () {}, child: const Text("See All"))
          ],
        ),
        SizedBox(
          height: 80,
          child: ListView.separated(
            itemCount: categories.length,
            scrollDirection: Axis.horizontal,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final cat = categories[index];
              return CategoryCard(name: cat['name'], icon: cat['icon'], color: cat['color']);
            },
          ),
        )
      ],
    );
  }

  Widget _productListSection() {
    if (_allProducts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      itemCount: _allProducts.length,
      itemBuilder: (context, index) {
        final product = _allProducts[index];
        final inCart = widget.cartItems.contains(product);
        final inWishlist = widget.wishlistItems.contains(product);
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    product.images.first,
                    width: 80,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text('₹${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.green)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange, size: 14),
                          Text(product.rating.toString(),
                              style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    IconButton(
                      icon: Icon(
                        inCart ? Icons.shopping_cart : Icons.add_shopping_cart,
                        color: Colors.green,
                        size: 22,
                      ),
                      onPressed: () => _handleAddToCart(product),
                    ),
                    IconButton(
                      icon: Icon(
                        inWishlist ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                        size: 22,
                      ),
                      onPressed: () => _handleAddToWishlist(product),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
