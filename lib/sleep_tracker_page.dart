import 'package:flutter/material.dart';

class SleepTrackerPage extends StatefulWidget {

  const SleepTrackerPage({
    super.key,
  });

  @override
  State<SleepTrackerPage> createState() =>
      _SleepTrackerPageState();
}

class _SleepTrackerPageState
    extends State<SleepTrackerPage> {

  double sleepHours = 7;

  final double goal = 8;

  @override
  Widget build(BuildContext context) {

    double progress =
        sleepHours / goal;

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Sleep Tracker 😴',
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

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

                    Colors.indigo,
                    Colors.deepPurple,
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

                    Icons.bedtime,

                    color: Colors.white,

                    size: 80,
                  ),

                  const SizedBox(height: 20),

                  Text(

                    '${sleepHours.toStringAsFixed(1)} Hours',

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 35,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  LinearProgressIndicator(

                    value: progress,

                    minHeight: 15,

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),

                    backgroundColor:
                        Colors.white24,

                    color: Colors.white,
                  ),

                  const SizedBox(height: 15),

                  Text(

                    '${(progress * 100).toInt()}% Of Sleep Goal',

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            const Text(

              'Adjust Your Sleep Hours ⏰',

              style: TextStyle(

                fontSize: 24,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Slider(

              value: sleepHours,

              min: 0,

              max: 12,

              divisions: 24,

              activeColor:
                  Colors.deepPurple,

              label:
                  sleepHours
                      .toStringAsFixed(1),

              onChanged: (value) {

                setState(() {

                  sleepHours =
                      value;
                });
              },
            ),

            const SizedBox(height: 40),

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                25,
              ),

              decoration: BoxDecoration(

                color:
                    Colors.deepPurple,

                borderRadius:
                    BorderRadius.circular(
                  25,
                ),
              ),

              child: Column(

                children: [

                  const Icon(

                    Icons.tips_and_updates,

                    color: Colors.white,

                    size: 50,
                  ),

                  const SizedBox(height: 15),

                  Text(

                    sleepHours >= 8

                        ? 'Excellent Sleep Quality 🔥'

                        : sleepHours >= 6

                            ? 'Good Sleep 👍'

                            : 'You Need More Sleep 😴',

                    textAlign:
                        TextAlign.center,

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 22,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}