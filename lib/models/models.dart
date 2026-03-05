import 'package:flutter/material.dart';

class Category {
  final String title;
  final String iconPath; // Or icon data
  final IconData iconData;

  Category({required this.title, required this.iconPath, required this.iconData});
}

class Product {
  final String category;
  final String name;
  final String store;
  final double price;
  final String imagePath; // We'll use a placeholder or generic network image
  final Color backgroundColor;
  final List<Ingredient> ingredients;
  final String description;

  Product({
    required this.category,
    required this.name,
    required this.store,
    required this.price,
    required this.imagePath,
    required this.backgroundColor,
    required this.ingredients,
    required this.description,
  });
}

class Ingredient {
  final String name;
  final String amount;
  final String percentage;

  Ingredient({required this.name, required this.amount, required this.percentage});
}
