import 'package:flutter/material.dart';
import 'catalog_screen.dart';

void main() {
  runApp(const HomeDecorApp());
}

class HomeDecorApp extends StatelessWidget {
  const HomeDecorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AR Furniture App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CatalogScreen(),
    );
  }
}