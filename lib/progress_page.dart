import 'package:flutter/material.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {

    final progressData = [

      {
        'title': 'Weight',
        'value': '-5 KG',
        'icon': Icons.monitor_weight,
        'color': Colors.green,
      },

      {
        'title': 'Calories Burned',
        'value': '12500 kcal',
        'icon': Icons.local_fire_department,
        'color': Colors.orange,
      },

      {
        'title': 'Workout Days',
        'value': '24 Days',
        'icon': Icons.fitness_center,
        'color': Colors.blue,
      },

      {
        'title': 'Water Intake',
        'value': '180 Cups',
        'icon': Icons.water_drop,
        'color': Colors.cyan,
      },
    ];

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Progress 📈',
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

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
                    Colors.green,
                    Colors.teal,
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(
                  25,
                ),
              ),

              child: const Column(

                children: [

                  Icon(
                    Icons.emoji_events,
                    color: Colors.white,
                    size: 80,
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Great Progress 🔥',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Keep Going!',

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'Your Statistics',

              style: TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            GridView.builder(

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              itemCount:
                  progressData.length,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount: 2,

                crossAxisSpacing: 15,

                mainAxisSpacing: 15,

                childAspectRatio: 1,
              ),

              itemBuilder:
                  (context, index) {

                return progressCard(
                  title:
                      progressData[index]
                          ['title'] as String,

                  value:
                      progressData[index]
                          ['value'] as String,

                  icon:
                      progressData[index]
                          ['icon'] as IconData,

                  color:
                      progressData[index]
                          ['color'] as Color,
                );
              },
            ),

            const SizedBox(height: 40),

            const Text(
              'Weekly Progress',

              style: TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            weeklyProgress(
              day: 'Mon',
              value: 0.7,
            ),

            weeklyProgress(
              day: 'Tue',
              value: 0.9,
            ),

            weeklyProgress(
              day: 'Wed',
              value: 0.5,
            ),

            weeklyProgress(
              day: 'Thu',
              value: 1.0,
            ),

            weeklyProgress(
              day: 'Fri',
              value: 0.8,
            ),

            weeklyProgress(
              day: 'Sat',
              value: 0.6,
            ),

            weeklyProgress(
              day: 'Sun',
              value: 0.9,
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget progressCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          20,
        ),

        boxShadow: [

          BoxShadow(
            color:
                Colors.grey.withOpacity(
              0.2,
            ),

            blurRadius: 10,
          ),
        ],
      ),

      child: Column(

        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          CircleAvatar(

            radius: 30,

            backgroundColor:
                color,

            child: Icon(
              icon,
              color: Colors.white,
              size: 30,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            value,

            style: const TextStyle(
              fontSize: 24,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget weeklyProgress({
    required String day,
    required double value,
  }) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 20,
      ),

      child: Row(

        children: [

          SizedBox(

            width: 50,

            child: Text(
              day,

              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          Expanded(

            child:
                LinearProgressIndicator(

              value: value,

              minHeight: 14,

              borderRadius:
                  BorderRadius.circular(
                20,
              ),

              backgroundColor:
                  Colors.grey.shade300,

              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}