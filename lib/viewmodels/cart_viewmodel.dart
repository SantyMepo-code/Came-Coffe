import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartViewModel extends ChangeNotifier {
  // Lista de items en el carrito
  final List<CartItem> _items = [];

  // Getter para obtener los items (solo lectura)
  List<CartItem> get items => _items;

  // Getter para obtener la cantidad total de items
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // Getter para calcular el total del carrito
  double get total => _items.fold(0.0, (sum, item) => sum + item.subtotal);

  // Agregar producto al carrito
  void addProduct(Product product) {
    // Verificar si el producto ya está en el carrito
    int existingIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      // Si ya existe, aumentar la cantidad
      _items[existingIndex].quantity++;
    } else {
      // Si no existe, agregarlo como nuevo item
      _items.add(CartItem(product: product));
    }

    // Notificar a los listeners que hubo cambios
    notifyListeners();
  }

  // Incrementar cantidad de un producto
  void incrementQuantity(int productId) {
    int index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  // Decrementar cantidad de un producto
  void decrementQuantity(int productId) {
    int index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        // Si la cantidad es 1, eliminar del carrito
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // Eliminar producto del carrito
  void removeProduct(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  // Limpiar todo el carrito
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // Verificar si un producto está en el carrito
  bool isInCart(int productId) {
    return _items.any((item) => item.product.id == productId);
  }

  // Obtener cantidad de un producto específico
  int getProductQuantity(int productId) {
    try {
      return _items.firstWhere((item) => item.product.id == productId).quantity;
    } catch (e) {
      return 0;
    }
  }
}