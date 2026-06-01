import 'dart:async';

import 'package:flutter/material.dart';

import 'login_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() =>
      _SplashPageState();
}

class _SplashPageState
    extends State<SplashPage>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration:
          const Duration(seconds: 2),
    );

    animation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );

    controller.repeat(
      reverse: true,
    );

    Timer(
      const Duration(seconds: 4),

      () {

        Navigator.pushReplacement(
          context,

          MaterialPageRoute(
            builder: (context) =>
                const LoginPage(),
          ),
        );
      },
    );
  }

  @override
  void dispose() {

    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          Colors.green.shade700,

      body: Center(

        child: FadeTransition(

          opacity: animation,

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              Container(

                padding:
                    const EdgeInsets.all(
                  25,
                ),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                    30,
                  ),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.black
                          .withOpacity(
                        0.2,
                      ),

                      blurRadius: 20,
                    ),
                  ],
                ),

                child: const Icon(

                  Icons.fitness_center,

                  color: Colors.green,

                  size: 90,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Healthy Fit',

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight:
                      FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Train Hard • Stay Healthy',

                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 50),

              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}