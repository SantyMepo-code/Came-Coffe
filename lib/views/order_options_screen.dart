import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/order.dart';
import '../viewmodels/cart_viewmodel.dart';
import '../utils/colors.dart';
import 'order_confirmation_screen.dart';

class OrderOptionsScreen extends StatefulWidget {
  const OrderOptionsScreen({Key? key}) : super(key: key);

  @override
  State<OrderOptionsScreen> createState() => _OrderOptionsScreenState();
}

class _OrderOptionsScreenState extends State<OrderOptionsScreen> {
  OrderType? _selectedOrderType;
  PaymentMethod? _selectedPaymentMethod;

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Opciones de Pedido',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sección: Tipo de pedido
                  const Text(
                    '¿Dónde consumirás?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildOrderTypeOption(OrderType.dineIn, Icons.restaurant),
                  const SizedBox(height: 12),
                  _buildOrderTypeOption(OrderType.takeaway, Icons.shopping_bag),
                  
                  const SizedBox(height: 40),
                  
                  // Sección: Método de pago
                  const Text(
                    'Método de pago',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildPaymentMethodOption(PaymentMethod.cash, Icons.money),
                  const SizedBox(height: 12),
                  _buildPaymentMethodOption(PaymentMethod.card, Icons.credit_card),
                ],
              ),
            ),
          ),
          
          // Botón confirmar pedido
          _buildBottomSection(context, cart),
        ],
      ),
    );
  }

  Widget _buildOrderTypeOption(OrderType type, IconData icon) {
    final isSelected = _selectedOrderType == type;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedOrderType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.secondary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected 
                  ? AppColors.primary 
                  : AppColors.accent.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.white : AppColors.accent,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              type.displayName,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.primary : AppColors.textDark,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodOption(PaymentMethod method, IconData icon) {
    final isSelected = _selectedPaymentMethod == method;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = method;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.secondary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected 
                  ? AppColors.primary 
                  : AppColors.accent.withOpacity(0.3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.white : AppColors.accent,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              method.displayName,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.primary : AppColors.textDark,
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSection(BuildContext context, CartViewModel cart) {
    final canConfirm = _selectedOrderType != null && _selectedPaymentMethod != null;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total:',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  '\$${cart.total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: canConfirm
                  ? () {
                      _confirmOrder(context, cart);
                    }
                  : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: canConfirm ? AppColors.primary : Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Confirmar Pedido',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmOrder(BuildContext context, CartViewModel cart) {
    // Crear el pedido
    final order = Order(
      orderNumber: Order.generateOrderNumber(),
      items: List.from(cart.items),
      total: cart.total,
      orderType: _selectedOrderType!,
      paymentMethod: _selectedPaymentMethod!,
    );

    // Navegar a la pantalla de confirmación
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => OrderConfirmationScreen(order: order),
      ),
    );

    // Limpiar el carrito
    cart.clearCart();
  }
}