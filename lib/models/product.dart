import 'category.dart';

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final Category category;
  final String? imageUrl; // Opcional por ahora

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrl,
  });
}