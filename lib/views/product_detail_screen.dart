import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../utils/colors.dart';
import 'package:provider/provider.dart';
import '../viewmodels/cart_viewmodel.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          product.name,
          style: const TextStyle(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Imagen grande del producto
                  Container(
                    width: double.infinity,
                    height: 300,
                    color: AppColors.secondary,
                    child: product.imageUrl != null
                      ? Image.network(
                          product.imageUrl!,
                          width: double.infinity,
                          height: 300,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColors.secondary,
                              child: Icon(
                                product.category == Category.cafe 
                                  ? Icons.coffee 
                                  : Icons.cake,
                                size: 120,
                                color: AppColors.accent,
                              ),
                            );
                          },
                        )
                      : Icon(
                          product.category == Category.cafe 
                            ? Icons.coffee 
                            : Icons.cake,
                          size: 120,
                          color: AppColors.accent,
                        ),
                  ),
                 
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nombre del producto
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Precio
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.accent,
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Título "Descripción"
                        const Text(
                          'Descripción',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        
                        const SizedBox(height: 8),
                        
                        // Descripción del producto
                        Text(
                          product.description,
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textDark.withOpacity(0.8),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Botón "Agregar al Carrito" (fijo en la parte inferior)
          Container(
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
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Acceder al CartViewModel y agregar el producto
                    context.read<CartViewModel>().addProduct(product);

                    // Mostrar mensaje de confirmación
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} agregado al carrito'),
                        backgroundColor: AppColors.primary,
                        duration: const Duration(seconds: 2),
                        action: SnackBarAction(
                          label: 'Ver Carrito',
                          textColor: AppColors.white,
                          onPressed: () {
                            // TODO: Navegar al carrito
                            print('Ir al carrito');
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Agregar al Carrito',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}