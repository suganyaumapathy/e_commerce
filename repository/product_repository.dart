import '../models/product.dart';

class ProductRepository {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Product(
        id: '1',
        name: 'Olive Shirt',
        description: 'Comfort fit shirt for men.',
        price: 499,
        images: ['https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=400&q=80'],
        rating: 4.4,
        category: 'Men',
      ),
      Product(
        id: '2',
        name: 'White Polo',
        description: 'Slim fit stylish t-shirt.',
        price: 1299,
        images: ['https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=400&q=80'],
        rating: 4.5,
        category: 'Men',
      ),
      Product(
        id: '3',
        name: 'Women\'s Dress',
        description: 'Stylish summer dress.',
        price: 799,
        images: ['https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=400&q=80'],
        rating: 4.6,
        category: 'Women',
      ),
      Product(
        id: '4',
        name: 'Smart Watch',
        description: 'Fitness tracker with AMOLED display.',
        price: 2999,
        images: ['https://images.unsplash.com/photo-1516574187841-cb9cc2ca948b?auto=format&fit=crop&w=400&q=80'],
        rating: 4.8,
        category: 'Electronics',
      ),
      Product(
        id: '5',
        name: 'Blue Handbag',
        description: 'Spacious and trendy handbag.',
        price: 899,
        images: ['https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?auto=format&fit=crop&w=400&q=80'],
        rating: 4.2,
        category: 'Bags',
      ),
    ];
  }
}
