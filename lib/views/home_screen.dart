import 'package:flutter/material.dart';
import '../utils/colors.dart';
import 'catalog_screen.dart';
import '../models/category.dart';
import 'package:provider/provider.dart';
import '../viewmodels/cart_viewmodel.dart';
import 'cart_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'CAME COFFEE',
         style: TextStyle(
           color: AppColors.white,
           fontWeight: FontWeight.bold,
         ),
        ),
        actions: [
          // Botón de búsqueda
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
          ),
          // Ícono del carrito con badge
          Consumer<CartViewModel>(
            builder: (context, cart, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart, color: AppColors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartScreen(),
                        ),
                      );
                    },
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            '${cart.itemCount}',
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
       ],
     ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pregunta principal
              const Text(
                '¿Qué quieres para hoy?',
                style: TextStyle(
                  fontSize: 20,
                  color: AppColors.textDark,
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Botón de CAFÉ
              _buildCategoryButton(
                context,
                'CAFÉ',
                Icons.coffee,
              ),
              
              const SizedBox(height: 20),
              
              // Botón de PASTELES
              _buildCategoryButton(
                context,
                'PASTELES',
                Icons.cake,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para crear los botones de categoría
  Widget _buildCategoryButton(BuildContext context, String title, IconData icon) {
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Category selectedCategory = title == 'CAFÉ' ? Category.cafe : Category.pasteles;

            Navigator.push(
              context,
              MaterialPageRoute(
              builder: (context) => CatalogScreen(category: selectedCategory),
              ),
            );  
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: AppColors.accent,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}