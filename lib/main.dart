import 'package:flutter/material.dart';

import 'core/app_colors.dart';
import 'screens/products_screen.dart';

void main() {
  runApp(const ProductlyApp());
}

class ProductlyApp extends StatelessWidget {
  const ProductlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Productly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          surface: AppColors.card,
        ),
        useMaterial3: true,
      ),
      home: const ProductsScreen(),
    );
  }
}

