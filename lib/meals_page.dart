import 'package:flutter/material.dart';

class MealsPage extends StatelessWidget {
const MealsPage({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Healthy Meals'),
),
body: ListView(
padding: const EdgeInsets.all(16),
children: const [

      MealCard(
        title: 'Chicken Meal',
        calories: '450 kcal',
        protein: '40g',
        carbs: '35g',
        fat: '10g',
        icon: Icons.restaurant,
      ),

      MealCard(
        title: 'Healthy Burger',
        calories: '650 kcal',
        protein: '35g',
        carbs: '50g',
        fat: '20g',
        icon: Icons.lunch_dining,
      ),

      MealCard(
        title: 'Healthy Breakfast',
        calories: '350 kcal',
        protein: '20g',
        carbs: '30g',
        fat: '12g',
        icon: Icons.free_breakfast,
      ),
    ],
  ),
);

}
}

class MealCard extends StatelessWidget {

final String title;
final String calories;
final String protein;
final String carbs;
final String fat;
final IconData icon;

const MealCard({
super.key,
required this.title,
required this.calories,
required this.protein,
required this.carbs,
required this.fat,
required this.icon,
});

@override
Widget build(BuildContext context) {

return Card(
  elevation: 5,
  margin: const EdgeInsets.only(bottom: 20),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),
  child: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      children: [

        Icon(
          icon,
          size: 70,
          color: Colors.green,
        ),

        const SizedBox(height: 15),

        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        Text(
          calories,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),

        const Divider(height: 30),

        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,
          children: [

            nutritionItem(
              'Protein',
              protein,
            ),

            nutritionItem(
              'Carbs',
              carbs,
            ),

            nutritionItem(
              'Fat',
              fat,
            ),
          ],
        ),
      ],
    ),
  ),
);

}

Widget nutritionItem(
String title,
String value,
) {
return Column(
children: [
Text(
title,
style: const TextStyle(
color: Colors.grey,
),
),
const SizedBox(height: 5),
Text(
value,
style: const TextStyle(
fontWeight:
FontWeight.bold,
),
),
],
);
}
}
