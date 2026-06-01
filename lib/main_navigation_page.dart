import 'package:flutter/material.dart';

import 'home_page.dart';
import 'meals_page.dart';
import 'workout_page.dart';
import 'profile_page.dart';

class MainNavigationPage
extends StatefulWidget {

final VoidCallback onThemeChanged;

const MainNavigationPage({
super.key,
required this.onThemeChanged,
});

@override
State<MainNavigationPage>
createState() =>
_MainNavigationPageState();
}

class _MainNavigationPageState
extends State<MainNavigationPage> {

int currentIndex = 0;

bool isDark = false;

@override
Widget build(BuildContext context) {

final List<Widget> pages = [

  HomePage(

    isDark: isDark,

    onThemeChanged: () {

      setState(() {

        isDark = !isDark;
      });

      widget.onThemeChanged();
    },
  ),

  const MealsPage(),

  const WorkoutPage(),

  const ProfilePage(),
];

return Scaffold(

  body: pages[currentIndex],

  bottomNavigationBar:
      BottomNavigationBar(

    currentIndex:
        currentIndex,

    selectedItemColor:
        Colors.green,

    unselectedItemColor:
        Colors.grey,

    type:
        BottomNavigationBarType.fixed,

    onTap: (index) {

      setState(() {

        currentIndex = index;
      });
    },

    items: const [

      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Home',
      ),

      BottomNavigationBarItem(
        icon: Icon(Icons.restaurant),
        label: 'Meals',
      ),

      BottomNavigationBarItem(
        icon: Icon(Icons.fitness_center),
        label: 'Workout',
      ),

      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: 'Profile',
      ),
    ],
  ),
);

}
}
