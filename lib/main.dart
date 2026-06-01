import 'package:flutter/material.dart';

import 'login_page.dart';
import 'main_navigation_page.dart';
import 'services/auth_service.dart';

void main() {
runApp(const HealthyFit());
}

class HealthyFit extends StatefulWidget {
const HealthyFit({super.key});

@override
State<HealthyFit> createState() =>
_HealthyFitState();
}

class _HealthyFitState
extends State<HealthyFit> {

bool isLoggedIn = false;

bool isDarkMode = false;

@override
void initState() {
super.initState();
checkLogin();
}

Future<void> checkLogin() async {

bool logged =
    await AuthService.isLoggedIn();

setState(() {
  isLoggedIn = logged;
});

}

void toggleTheme() {

setState(() {

  isDarkMode = !isDarkMode;
});

}

@override
Widget build(BuildContext context) {

return MaterialApp(

  debugShowCheckedModeBanner: false,

  title: 'Healthy Fit',

  theme: ThemeData.light(),

  darkTheme: ThemeData.dark(),

  themeMode:
      isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

  home: isLoggedIn

      ? MainNavigationPage(
          onThemeChanged:
              toggleTheme,
        )

      : const LoginPage(),
);

}
}
