import 'product.dart';
import 'category.dart';

class ProductsData {
  static List<Product> allProducts = [
    // ========== CAFÉS ==========
    Product(
      id: 1,
      name: 'Café Americano',
      description: 'Café negro suave y aromático, perfecto para comenzar el día',
      price: 3.50,
      category: Category.cafe,
      imageUrl: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=400&q=80',
    ),
    Product(
      id: 2,
      name: 'Cappuccino',
      description: 'Espresso con leche vaporizada y espuma cremosa',
      price: 4.00,
      category: Category.cafe,
      imageUrl: 'https://picsum.photos/400/400?random=2',
    ),
    Product(
      id: 3,
      name: 'Latte',
      description: 'Café con leche suave y sedoso, ideal para cualquier momento',
      price: 4.50,
      category: Category.cafe,
      imageUrl: 'https://picsum.photos/400/400?random=3',
    ),
    Product(
      id: 4,
      name: 'Espresso',
      description: 'Café concentrado y fuerte, pura energía en una taza pequeña',
      price: 2.50,
      category: Category.cafe,
      imageUrl: 'https://picsum.photos/400/400?random=4',
    ),
    Product(
      id: 5,
      name: 'Mocha',
      description: 'Deliciosa mezcla de café, chocolate y leche cremosa',
      price: 5.00,
      category: Category.cafe,
      imageUrl: 'https://picsum.photos/400/400?random=5',
    ),
    
    // ========== PASTELES ==========
    Product(
      id: 6,
      name: 'Croissant',
      description: 'Croissant francés hojaldrado y mantecoso, recién horneado',
      price: 2.50,
      category: Category.pasteles,
      imageUrl: 'https://picsum.photos/400/400?random=6',
    ),
    Product(
      id: 7,
      name: 'Brownie',
      description: 'Brownie de chocolate intenso con nueces, húmedo y delicioso',
      price: 3.00,
      category: Category.pasteles,
      imageUrl: 'https://picsum.photos/400/400?random=7',
    ),
    Product(
      id: 8,
      name: 'Cheesecake',
      description: 'Suave cheesecake de vainilla con base de galleta',
      price: 4.50,
      category: Category.pasteles,
      imageUrl: 'https://picsum.photos/400/400?random=8',
    ),
    Product(
      id: 9,
      name: 'Cookie',
      description: 'Cookie de chispas de chocolate, crujiente por fuera y suave por dentro',
      price: 1.50,
      category: Category.pasteles,
      imageUrl: 'https://picsum.photos/400/400?random=9',
    ),
    Product(
      id: 10,
      name: 'Muffin',
      description: 'Muffin de arándanos esponjoso, perfecto para acompañar tu café',
      price: 2.00,
      category: Category.pasteles,
      imageUrl: 'https://picsum.photos/400/400?random=10',
    ),
  ];

  static List<Product> getProductsByCategory(Category category) {
    return allProducts.where((product) => product.category == category).toList();
  }

  static Product? getProductById(int id) {
    try {
      return allProducts.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}