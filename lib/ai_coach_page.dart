import 'package:flutter/material.dart';

class AICoachPage extends StatefulWidget {

  const AICoachPage({
    super.key,
  });

  @override
  State<AICoachPage> createState() =>
      _AICoachPageState();
}

class _AICoachPageState
    extends State<AICoachPage> {

  final List<String> tips = [

    'Drink more water daily 💧',

    'Train consistently every week 🏋️',

    'Sleep at least 8 hours 😴',

    'Eat high protein meals 🍗',

    'Do cardio 3 times weekly 🏃',

    'Stay disciplined and trust the process 🔥',
  ];

  int currentTip = 0;

  void nextTip() {

    setState(() {

      currentTip++;

      if (currentTip >= tips.length) {

        currentTip = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'AI Coach 🤖',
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

                    Colors.deepPurple,
                    Colors.purple,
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

                    Icons.smart_toy,

                    color: Colors.white,

                    size: 90,
                  ),

                  const SizedBox(height: 25),

                  const Text(

                    'Your Personal AI Coach',

                    textAlign:
                        TextAlign.center,

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 30,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(

                    tips[currentTip],

                    textAlign:
                        TextAlign.center,

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Expanded(

              child: ListView(

                children: [

                  coachCard(

                    icon:
                        Icons.fitness_center,

                    title:
                        'Workout Advice',

                    subtitle:
                        'Train hard with progressive overload.',
                  ),

                  coachCard(

                    icon:
                        Icons.restaurant,

                    title:
                        'Nutrition Advice',

                    subtitle:
                        'Focus on protein and healthy carbs.',
                  ),

                  coachCard(

                    icon:
                        Icons.nightlight,

                    title:
                        'Recovery Advice',

                    subtitle:
                        'Recovery is just as important as training.',
                  ),

                  coachCard(

                    icon:
                        Icons.favorite,

                    title:
                        'Motivation',

                    subtitle:
                        'Consistency beats motivation every time.',
                  ),
                ],
              ),
            ),

            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

                style:
                    ElevatedButton.styleFrom(

                  backgroundColor:
                      Colors.deepPurple,

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                ),

                onPressed: nextTip,

                child: const Text(

                  'Generate New Tip ✨',

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 20,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget coachCard({

    required IconData icon,

    required String title,

    required String subtitle,
  }) {

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 20,
      ),

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          25,
        ),

        boxShadow: [

          BoxShadow(

            color:
                Colors.grey.withOpacity(
              0.15,
            ),

            blurRadius: 10,
          ),
        ],
      ),

      child: Row(

        children: [

          Container(

            padding:
                const EdgeInsets.all(
              15,
            ),

            decoration: BoxDecoration(

              color:
                  Colors.deepPurple,

              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),

            child: Icon(

              icon,

              color: Colors.white,

              size: 35,
            ),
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

                    fontSize: 20,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(

                  subtitle,

                  style: const TextStyle(

                    color: Colors.grey,

                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}