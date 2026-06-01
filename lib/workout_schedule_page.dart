import 'dart:async';

import 'package:flutter/material.dart';

class WorkoutSchedulePage
    extends StatefulWidget {

  const WorkoutSchedulePage({
    super.key,
  });

  @override
  State<WorkoutSchedulePage>
      createState() =>
          _WorkoutSchedulePageState();
}

class _WorkoutSchedulePageState
    extends State<WorkoutSchedulePage> {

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
        }
      },
    );
  }

  void resetTimer() {

    timer?.cancel();

    setState(() {

      seconds = 60;

      isRunning = false;
    });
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
          'Workout Plans 🏋️',
        ),
      ),

      body: ListView(

        padding:
            const EdgeInsets.all(20),

        children: [

          workoutCard(

            title:
                'Push Workout',

            subtitle:
                'Chest • Shoulder • Triceps',

            color:
                Colors.red,
          ),

          workoutCard(

            title:
                'Pull Workout',

            subtitle:
                'Back • Biceps',

            color:
                Colors.blue,
          ),

          workoutCard(

            title:
                'Leg Day',

            subtitle:
                'Quads • Hamstrings • Calves',

            color:
                Colors.green,
          ),

          const SizedBox(height: 35),

          Container(

            width: double.infinity,

            padding:
                const EdgeInsets.all(
              30,
            ),

            decoration: BoxDecoration(

              gradient:
                  const LinearGradient(

                colors: [

                  Colors.orange,
                  Colors.deepOrange,
                ],
              ),

              borderRadius:
                  BorderRadius.circular(
                30,
              ),
            ),

            child: Column(

              children: [

                const Icon(

                  Icons.timer,

                  color: Colors.white,

                  size: 80,
                ),

                const SizedBox(height: 20),

                const Text(

                  'Workout Timer',

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 28,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(

                  '$seconds s',

                  style: const TextStyle(

                    color: Colors.white,

                    fontSize: 50,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                Row(

                  children: [

                    Expanded(

                      child: ElevatedButton(

                        style:
                            ElevatedButton.styleFrom(

                          backgroundColor:
                              Colors.white,
                        ),

                        onPressed:
                            startTimer,

                        child: const Text(

                          'Start',

                          style: TextStyle(

                            color:
                                Colors.orange,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    Expanded(

                      child: ElevatedButton(

                        style:
                            ElevatedButton.styleFrom(

                          backgroundColor:
                              Colors.white,
                        ),

                        onPressed:
                            resetTimer,

                        child: const Text(

                          'Reset',

                          style: TextStyle(

                            color:
                                Colors.orange,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget workoutCard({

    required String title,

    required String subtitle,

    required Color color,
  }) {

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 25,
      ),

      padding:
          const EdgeInsets.all(
        25,
      ),

      decoration: BoxDecoration(

        color: color,

        borderRadius:
            BorderRadius.circular(
          30,
        ),
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(

            title,

            style: const TextStyle(

              color: Colors.white,

              fontSize: 28,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(

            subtitle,

            style: const TextStyle(

              color: Colors.white70,

              fontSize: 18,
            ),
          ),

          const SizedBox(height: 25),

          Row(

            children: [

              infoChip(
                '45 Min',
              ),

              const SizedBox(width: 15),

              infoChip(
                '4 Sets',
              ),

              const SizedBox(width: 15),

              infoChip(
                'Intermediate',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget infoChip(
    String text,
  ) {

    return Container(

      padding:
          const EdgeInsets.symmetric(

        horizontal: 15,

        vertical: 10,
      ),

      decoration: BoxDecoration(

        color: Colors.white24,

        borderRadius:
            BorderRadius.circular(
          20,
        ),
      ),

      child: Text(

        text,

        style: const TextStyle(

          color: Colors.white,

          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }
}