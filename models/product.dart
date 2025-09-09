class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> images;
  final double rating;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.images,
    required this.rating,
    required this.category,
  });
}
