import 'dart:async';

import 'package:flutter/material.dart';

class WorkoutTimerPage
    extends StatefulWidget {

  const WorkoutTimerPage({
    super.key,
  });

  @override
  State<WorkoutTimerPage>
      createState() =>
          _WorkoutTimerPageState();
}

class _WorkoutTimerPageState
    extends State<WorkoutTimerPage> {

  int seconds = 60;

  Timer? timer;

  bool isRunning = false;

  void startTimer() {

    if (isRunning) return;

    isRunning = true;

    timer = Timer.periodic(

      const Duration(seconds: 1),

      (timer) {

        if (seconds > 0) {

          setState(() {

            seconds--;
          });
        }

        else {

          timer.cancel();

          isRunning = false;

          ScaffoldMessenger.of(context)
              .showSnackBar(

            const SnackBar(

              content: Text(
                'Workout Finished 🔥',
              ),
            ),
          );
        }
      },
    );
  }

  void pauseTimer() {

    timer?.cancel();

    isRunning = false;
  }

  void resetTimer() {

    timer?.cancel();

    setState(() {

      seconds = 60;

      isRunning = false;
    });
  }

  String formatTime(int seconds) {

    final minutes =
        (seconds ~/ 60)
            .toString()
            .padLeft(2, '0');

    final secs =
        (seconds % 60)
            .toString()
            .padLeft(2, '0');

    return '$minutes:$secs';
  }

  @override
  void dispose() {

    timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Workout Timer ⏱️',
        ),
      ),

      body: Center(

        child: Padding(

          padding:
              const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              Container(

                width: 250,

                height: 250,

                decoration: BoxDecoration(

                  shape: BoxShape.circle,

                  gradient:
                      const LinearGradient(

                    colors: [

                      Colors.orange,
                      Colors.deepOrange,
                    ],
                  ),

                  boxShadow: [

                    BoxShadow(

                      color: Colors.orange
                          .withOpacity(0.4),

                      blurRadius: 20,
                    ),
                  ],
                ),

                child: Center(

                  child: Text(

                    formatTime(seconds),

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 55,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              Row(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.green,

                      padding:
                          const EdgeInsets.symmetric(

                        horizontal: 30,

                        vertical: 18,
                      ),
                    ),

                    onPressed:
                        startTimer,

                    child: const Text(

                      'Start',

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.orange,

                      padding:
                          const EdgeInsets.symmetric(

                        horizontal: 30,

                        vertical: 18,
                      ),
                    ),

                    onPressed:
                        pauseTimer,

                    child: const Text(

                      'Pause',

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.red,

                      padding:
                          const EdgeInsets.symmetric(

                        horizontal: 30,

                        vertical: 18,
                      ),
                    ),

                    onPressed:
                        resetTimer,

                    child: const Text(

                      'Reset',

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}