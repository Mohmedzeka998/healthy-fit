import 'package:flutter/material.dart';

class ChallengesPage extends StatefulWidget {

  const ChallengesPage({
    super.key,
  });

  @override
  State<ChallengesPage> createState() =>
      _ChallengesPageState();
}

class _ChallengesPageState
    extends State<ChallengesPage> {

  List<Map<String, dynamic>>
      challenges = [

    {

      'title':
          '10K Steps Challenge',

      'progress': 0.7,

      'color': Colors.purple,
    },

    {

      'title':
          'Drink 8 Cups Water',

      'progress': 0.5,

      'color': Colors.blue,
    },

    {

      'title':
          'Workout 5 Days',

      'progress': 0.9,

      'color': Colors.red,
    },

    {

      'title':
          'Sleep 8 Hours',

      'progress': 0.6,

      'color': Colors.indigo,
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Challenges 🏆',
        ),
      ),

      body: ListView.builder(

        padding:
            const EdgeInsets.all(20),

        itemCount:
            challenges.length,

        itemBuilder:
            (context, index) {

          final challenge =
              challenges[index];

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

              color:
                  challenge['color'],

              borderRadius:
                  BorderRadius.circular(
                30,
              ),
            ),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Row(

                  children: [

                    const Icon(

                      Icons.emoji_events,

                      color: Colors.white,

                      size: 40,
                    ),

                    const SizedBox(width: 15),

                    Expanded(

                      child: Text(

                        challenge['title'],

                        style:
                            const TextStyle(

                          color: Colors.white,

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                LinearProgressIndicator(

                  value:
                      challenge['progress'],

                  minHeight: 14,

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

                  '${(challenge['progress'] * 100).toInt()}% Completed',

                  style: const TextStyle(

                    color: Colors.white,

                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(

                  width: double.infinity,

                  height: 55,

                  child: ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.white,

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),

                    onPressed: () {

                      setState(() {

                        challenge['progress'] +=
                            0.1;

                        if (challenge['progress'] >
                            1) {

                          challenge['progress'] =
                              1.0;
                        }
                      });
                    },

                    child: Text(

                      challenge['progress'] >= 1

                          ? 'Completed ✅'

                          : 'Update Progress',

                      style: TextStyle(

                        color:
                            challenge['color'],

                        fontSize: 18,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}