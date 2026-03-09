import 'package:flutter/material.dart';
import 'dart:async';
import '../models/order.dart';
import '../utils/colors.dart';
import 'home_screen.dart';

class OrderTrackingScreen extends StatefulWidget {
  final Order order;

  const OrderTrackingScreen({
    Key? key,
    required this.order,
  }) : super(key: key);

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Simular cambio de estado automático
    _startStatusSimulation();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startStatusSimulation() {
    // Después de 30 segundos, cambiar a "Listo"
    _timer = Timer(const Duration(seconds: 30), () {
      if (mounted && widget.order.status == OrderStatus.preparing) {
        setState(() {
          widget.order.status = OrderStatus.ready;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Seguimiento de Pedido',
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Número de pedido
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Número de Pedido',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.order.orderNumber,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Estado actual
            _buildCurrentStatus(),
            
            const SizedBox(height: 40),
            
            // Timeline de estados
            _buildStatusTimeline(),
            
            const SizedBox(height: 40),
            
            // Botón volver al inicio
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Volver al Inicio',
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

  Widget _buildCurrentStatus() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(
            _getStatusIcon(widget.order.status),
            size: 64,
            color: AppColors.primary,
          ),
          const SizedBox(height: 16),
          Text(
            widget.order.status.displayName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.order.status.description,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textDark.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTimeline() {
    return Column(
      children: [
        _buildTimelineItem(
          OrderStatus.preparing,
          Icons.restaurant,
          isFirst: true,
        ),
        _buildTimelineItem(
          OrderStatus.ready,
          Icons.notifications_active,
        ),
        _buildTimelineItem(
          OrderStatus.delivered,
          Icons.check_circle,
          isLast: true,
        ),
      ],
    );
  }

  Widget _buildTimelineItem(
    OrderStatus status,
    IconData icon, {
    bool isFirst = false,
    bool isLast = false,
  }) {
    final isActive = widget.order.status.index >= status.index;
    final isCurrent = widget.order.status == status;

    return Row(
      children: [
        // Línea vertical
        Column(
          children: [
            if (!isFirst)
              Container(
                width: 2,
                height: 30,
                color: isActive ? AppColors.primary : Colors.grey.shade300,
              ),
            // Círculo
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: AppColors.white,
                size: 20,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: isActive ? AppColors.primary : Colors.grey.shade300,
              ),
          ],
        ),
        
        const SizedBox(width: 16),
        
        // Texto
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isCurrent 
                ? AppColors.primary.withOpacity(0.1)
                : AppColors.secondary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status.displayName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                color: isActive ? AppColors.textDark : Colors.grey.shade600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  IconData _getStatusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.preparing:
        return Icons.restaurant;
      case OrderStatus.ready:
        return Icons.notifications_active;
      case OrderStatus.delivered:
        return Icons.check_circle;
    }
  }
}