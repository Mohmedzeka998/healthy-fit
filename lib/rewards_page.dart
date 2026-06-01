import 'package:flutter/material.dart';

class RewardsPage extends StatefulWidget {

  const RewardsPage({
    super.key,
  });

  @override
  State<RewardsPage> createState() =>
      _RewardsPageState();
}

class _RewardsPageState
    extends State<RewardsPage> {

  int points = 1250;

  List<Map<String, dynamic>>
      rewards = [

    {

      'title':
          'Free Protein Shake',

      'points': 500,

      'icon':
          Icons.local_drink,

      'color':
          Colors.orange,
    },

    {

      'title':
          'Premium Workout Plan',

      'points': 1000,

      'icon':
          Icons.fitness_center,

      'color':
          Colors.red,
    },

    {

      'title':
          'VIP Gym Badge',

      'points': 1500,

      'icon':
          Icons.workspace_premium,

      'color':
          Colors.purple,
    },

    {

      'title':
          'Nutrition Guide',

      'points': 700,

      'icon':
          Icons.menu_book,

      'color':
          Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Rewards 🎁',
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

                    Icons.workspace_premium,

                    color: Colors.white,

                    size: 80,
                  ),

                  const SizedBox(height: 20),

                  const Text(

                    'Your Reward Points',

                    style: TextStyle(

                      color: Colors.white70,

                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(

                    '$points',

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 45,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            Expanded(

              child: ListView.builder(

                itemCount:
                    rewards.length,

                itemBuilder:
                    (context, index) {

                  final reward =
                      rewards[index];

                  bool canRedeem =
                      points >=
                      (reward['points'] as int);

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

                          color:
                              Colors.grey.withOpacity(
                            0.15,
                          ),

                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Column(

                      children: [

                        Row(

                          children: [

                            Container(

                              padding:
                                  const EdgeInsets.all(
                                15,
                              ),

                              decoration: BoxDecoration(

                                color:
                                    reward['color'],

                                borderRadius:
                                    BorderRadius.circular(
                                  20,
                                ),
                              ),

                              child: Icon(

                                reward['icon'],

                                color:
                                    Colors.white,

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

                                    reward['title'],

                                    style:
                                        const TextStyle(

                                      fontSize: 22,

                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(

                                    '${reward['points']} Points',

                                    style:
                                        const TextStyle(

                                      color: Colors.grey,

                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        SizedBox(

                          width: double.infinity,

                          height: 55,

                          child: ElevatedButton(

                            style:
                                ElevatedButton.styleFrom(

                              backgroundColor:

                                  canRedeem

                                      ? reward['color']

                                      : Colors.grey,

                              shape:
                                  RoundedRectangleBorder(

                                borderRadius:
                                    BorderRadius.circular(
                                  20,
                                ),
                              ),
                            ),

                            onPressed:

                                canRedeem

                                    ? () {

                                        setState(() {

                                          points -=
                                              reward['points'] as int;
                                        });

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(

                                          SnackBar(

                                            content: Text(

                                              '${reward['title']} Redeemed 🎉',
                                            ),
                                          ),
                                        );
                                      }

                                    : null,

                            child: Text(

                              canRedeem

                                  ? 'Redeem Now'

                                  : 'Not Enough Points',

                              style: const TextStyle(

                                color: Colors.white,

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
            ),
          ],
        ),
      ),
    );
  }
}