import 'package:flutter/material.dart';

class StatisticsPage extends StatelessWidget {

  const StatisticsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Statistics 📊',
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            statCard(

              title:
                  'Calories Burned',

              value:
                  '1840 kcal',

              color:
                  Colors.orange,

              icon:
                  Icons.local_fire_department,
            ),

            statCard(

              title:
                  'Daily Steps',

              value:
                  '7,250',

              color:
                  Colors.purple,

              icon:
                  Icons.directions_walk,
            ),

            statCard(

              title:
                  'Water Intake',

              value:
                  '5 Cups',

              color:
                  Colors.blue,

              icon:
                  Icons.water_drop,
            ),

            statCard(

              title:
                  'Workout Time',

              value:
                  '1h 35m',

              color:
                  Colors.red,

              icon:
                  Icons.fitness_center,
            ),

            statCard(

              title:
                  'Sleep Hours',

              value:
                  '7.5 Hours',

              color:
                  Colors.indigo,

              icon:
                  Icons.bedtime,
            ),

            const SizedBox(height: 30),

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

                    Colors.green,
                    Colors.teal,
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

                    Icons.insights,

                    color: Colors.white,

                    size: 80,
                  ),

                  const SizedBox(height: 20),

                  const Text(

                    'Weekly Progress',

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(

                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,

                    children: [

                      progressColumn(
                        'Mon',
                        0.7,
                      ),

                      progressColumn(
                        'Tue',
                        0.5,
                      ),

                      progressColumn(
                        'Wed',
                        0.9,
                      ),

                      progressColumn(
                        'Thu',
                        0.8,
                      ),

                      progressColumn(
                        'Fri',
                        1.0,
                      ),

                      progressColumn(
                        'Sat',
                        0.6,
                      ),

                      progressColumn(
                        'Sun',
                        0.4,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statCard({

    required String title,

    required String value,

    required Color color,

    required IconData icon,
  }) {

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 20,
      ),

      padding:
          const EdgeInsets.all(
        25,
      ),

      decoration: BoxDecoration(

        color: color,

        borderRadius:
            BorderRadius.circular(
          25,
        ),
      ),

      child: Row(

        children: [

          Icon(

            icon,

            color: Colors.white,

            size: 50,
          ),

          const SizedBox(width: 20),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  title,

                  style: const TextStyle(

                    color: Colors.white70,

                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 8),

                Text(

                  value,

                  style: const TextStyle(

                    color: Colors.white,

                    fontSize: 28,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget progressColumn(

    String day,

    double value,
  ) {

    return Column(

      children: [

        Container(

          width: 20,

          height: 120 * value,

          decoration: BoxDecoration(

            color: Colors.white,

            borderRadius:
                BorderRadius.circular(
              20,
            ),
          ),
        ),

        const SizedBox(height: 10),

        Text(

          day,

          style: const TextStyle(

            color: Colors.white,
          ),
        ),
      ],
    );
  }
}