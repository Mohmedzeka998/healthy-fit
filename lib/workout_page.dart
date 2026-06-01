import 'dart:async';

import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class WorkoutPage extends StatefulWidget {

  const WorkoutPage({
    super.key,
  });

  @override
  State<WorkoutPage> createState() =>
      _WorkoutPageState();
}

class _WorkoutPageState
    extends State<WorkoutPage> {

  Timer? timer;

  bool isRunning = false;

  int selectedIndex = -1;

  int totalSeconds = 30;

  int currentSeconds = 30;

  double caloriesBurned = 0;

  final workouts = [

    {
      'title': 'Push Ups',
      'duration': 30,
      'calories': 120,
      'icon': Icons.fitness_center,
      'color': Colors.orange,
    },

    {
      'title': 'Running',
      'duration': 45,
      'calories': 300,
      'icon': Icons.directions_run,
      'color': Colors.green,
    },

    {
      'title': 'Cycling',
      'duration': 40,
      'calories': 250,
      'icon': Icons.pedal_bike,
      'color': Colors.blue,
    },

    {
      'title': 'Yoga',
      'duration': 35,
      'calories': 90,
      'icon': Icons.self_improvement,
      'color': Colors.purple,
    },
  ];

  void startWorkout(int index) {

    timer?.cancel();

    final workout =
        workouts[index];

    setState(() {

      selectedIndex = index;

      totalSeconds =
          workout['duration']
              as int;

      currentSeconds =
          totalSeconds;

      isRunning = true;

      caloriesBurned = 0;
    });

    timer = Timer.periodic(

      const Duration(seconds: 1),

      (timer) {

        if (currentSeconds > 0) {

          setState(() {

            currentSeconds--;

            caloriesBurned +=
                (workout['calories']
                        as int) /
                    totalSeconds;
          });
        }

        else {

          timer.cancel();

          setState(() {

            isRunning = false;
          });

          showFinishedDialog(
            workout['title']
                as String,
          );
        }
      },
    );
  }

  void pauseWorkout() {

    timer?.cancel();

    setState(() {

      isRunning = false;
    });
  }

  void resumeWorkout() {

    if (isRunning) return;

    setState(() {

      isRunning = true;
    });

    timer = Timer.periodic(

      const Duration(seconds: 1),

      (timer) {

        if (currentSeconds > 0) {

          setState(() {

            currentSeconds--;
          });
        }

        else {

          timer.cancel();

          isRunning = false;

          showFinishedDialog(

            workouts[selectedIndex]
                    ['title']
                as String,
          );
        }
      },
    );
  }

  void resetWorkout() {

    timer?.cancel();

    setState(() {

      currentSeconds =
          totalSeconds;

      isRunning = false;

      caloriesBurned = 0;
    });
  }

  void showFinishedDialog(
    String workout,
  ) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            'Workout Finished 🔥',
          ),

          content: Text(
            '$workout Completed Successfully!',
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(
                  context,
                );
              },

              child: const Text(
                'Awesome',
              ),
            ),
          ],
        );
      },
    );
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
          'Workout Pro 💪',
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            if (selectedIndex != -1)

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                  25,
                ),

                decoration: BoxDecoration(

                  gradient:
                      const LinearGradient(

                    colors: [

                      Colors.deepOrange,
                      Colors.orange,
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    30,
                  ),
                ),

                child: Column(

                  children: [

                    CircularPercentIndicator(

                      radius: 100,

                      lineWidth: 15,

                      percent:
                          currentSeconds /
                              totalSeconds,

                      animation: true,

                      circularStrokeCap:
                          CircularStrokeCap
                              .round,

                      progressColor:
                          Colors.white,

                      backgroundColor:
                          Colors.white24,

                      center: Column(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [

                          Text(

                            formatTime(
                              currentSeconds,
                            ),

                            style:
                                const TextStyle(

                              color:
                                  Colors.white,

                              fontSize: 36,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          const Text(

                            'Remaining',

                            style: TextStyle(

                              color:
                                  Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    Text(

                      workouts[selectedIndex]
                              ['title']
                          as String,

                      style: const TextStyle(

                        color: Colors.white,

                        fontSize: 30,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(

                      'Calories Burned: ${caloriesBurned.toStringAsFixed(1)}',

                      style: const TextStyle(

                        color: Colors.white,

                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 30),

                    Row(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        ElevatedButton(

                          style:
                              ElevatedButton
                                  .styleFrom(

                            backgroundColor:
                                Colors.green,
                          ),

                          onPressed:
                              resumeWorkout,

                          child: const Text(

                            'Resume',

                            style: TextStyle(

                              color:
                                  Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 15,
                        ),

                        ElevatedButton(

                          style:
                              ElevatedButton
                                  .styleFrom(

                            backgroundColor:
                                Colors.orange,
                          ),

                          onPressed:
                              pauseWorkout,

                          child: const Text(

                            'Pause',

                            style: TextStyle(

                              color:
                                  Colors.white,
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 15,
                        ),

                        ElevatedButton(

                          style:
                              ElevatedButton
                                  .styleFrom(

                            backgroundColor:
                                Colors.red,
                          ),

                          onPressed:
                              resetWorkout,

                          child: const Text(

                            'Reset',

                            style: TextStyle(

                              color:
                                  Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 35),

            const Text(

              'Workout Plans 🏋️',

              style: TextStyle(

                fontSize: 30,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            ListView.builder(

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              itemCount:
                  workouts.length,

              itemBuilder:
                  (context, index) {

                final workout =
                    workouts[index];

                return Container(

                  margin:
                      const EdgeInsets.only(
                    bottom: 20,
                  ),

                  padding:
                      const EdgeInsets.all(
                    20,
                  ),

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      25,
                    ),

                    boxShadow: [

                      BoxShadow(

                        color: Colors.grey
                            .withOpacity(
                          0.15,
                        ),

                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Row(

                    children: [

                      Container(

                        width: 75,

                        height: 75,

                        decoration:
                            BoxDecoration(

                          color:
                              (workout['color']
                                      as Color)
                                  .withOpacity(
                            0.15,
                          ),

                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),

                        child: Icon(

                          workout['icon']
                              as IconData,

                          color:
                              workout['color']
                                  as Color,

                          size: 40,
                        ),
                      ),

                      const SizedBox(width: 20),

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Text(

                              workout['title']
                                  as String,

                              style:
                                  const TextStyle(

                                fontSize: 24,

                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const SizedBox(
                              height: 10,
                            ),

                            Text(

                              '${workout['duration']} Seconds',

                              style:
                                  const TextStyle(

                                color:
                                    Colors.grey,

                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),

                      ElevatedButton(

                        style:
                            ElevatedButton
                                .styleFrom(

                          backgroundColor:
                              workout['color']
                                  as Color,
                        ),

                        onPressed: () {

                          startWorkout(
                            index,
                          );
                        },

                        child: const Text(

                          'Start',

                          style: TextStyle(

                            color:
                                Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}