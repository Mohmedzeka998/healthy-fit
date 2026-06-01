import 'package:flutter/material.dart';

class MealDetailsPage extends StatelessWidget {
  final String title;
  final String image;
  final String calories;
  final String protein;
  final String carbs;
  final String fat;

  const MealDetailsPage({
    super.key,
    required this.title,
    required this.image,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text(title),
      ),
    );
  }
}