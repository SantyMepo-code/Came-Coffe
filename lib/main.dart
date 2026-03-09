import 'package:flutter/material.dart';
import 'utils/colors.dart';
import 'views/home_screen.dart';
import 'package:provider/provider.dart';
import 'viewmodels/cart_viewmodel.dart';
import 'views/login_screen.dart';

void main() {
  runApp(const CameCoffeeApp());
}

class CameCoffeeApp extends StatelessWidget {
  const CameCoffeeApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartViewModel(),
      child: MaterialApp(
        title: 'CAME COFFEE',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          fontFamily: 'Roboto',
        ),
        home: const LoginScreen(),
      ),
    );
  }
}