import 'cart_item.dart';

enum OrderType {
  dineIn,    // Comer aquí
  takeaway,  // Para llevar
}

enum PaymentMethod {
  cash,      // Efectivo
  card,      // Tarjeta
}

enum OrderStatus {
  preparing,      // En preparación
  ready,          // Listo para recoger
  delivered,      // Entregado
}

class Order {
  final String orderNumber;
  final List<CartItem> items;
  final double total;
  final OrderType orderType;
  final PaymentMethod paymentMethod;
  final DateTime createdAt;
  OrderStatus status;  // Ya no es final, puede cambiar

  Order({
    required this.orderNumber,
    required this.items,
    required this.total,
    required this.orderType,
    required this.paymentMethod,
    DateTime? createdAt,
    this.status = OrderStatus.preparing,  // Estado inicial
  }) : createdAt = createdAt ?? DateTime.now();

  // Método para generar un número de orden único
  static String generateOrderNumber() {
    final now = DateTime.now();
    return 'CC${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}'
        '-${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
  }
}

// Extensiones para obtener nombres en español
extension OrderTypeExtension on OrderType {
  String get displayName {
    switch (this) {
      case OrderType.dineIn:
        return 'Comer aquí';
      case OrderType.takeaway:
        return 'Para llevar';
    }
  }
}

extension PaymentMethodExtension on PaymentMethod {
  String get displayName {
    switch (this) {
      case PaymentMethod.cash:
        return 'Efectivo en caja';
      case PaymentMethod.card:
        return 'Tarjeta';
    }
  }
}

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.preparing:
        return 'En preparación';
      case OrderStatus.ready:
        return 'Listo para recoger';
      case OrderStatus.delivered:
        return 'Entregado';
    }
  }
  
  String get description {
    switch (this) {
      case OrderStatus.preparing:
        return 'Tu pedido está siendo preparado';
      case OrderStatus.ready:
        return 'Tu pedido está listo. Acércate a la caja';
      case OrderStatus.delivered:
        return 'Tu pedido ha sido entregado. ¡Disfruta!';
    }
  }
}