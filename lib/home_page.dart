import 'package:flutter/material.dart';

import 'community_page.dart';
import 'water_tracker_page.dart';
import 'sleep_tracker_page.dart';
import 'step_counter_page.dart';
import 'statistics_page.dart';
import 'ai_coach_page.dart';
import 'rewards_page.dart';
import 'challenges_page.dart';

class HomePage extends StatelessWidget {

  final bool isDark;

  final VoidCallback onThemeChanged;

  const HomePage({

    super.key,

    required this.isDark,

    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Healthy Fit 🔥',
        ),

        actions: [

          IconButton(

            onPressed: onThemeChanged,

            icon: Icon(

              isDark

                  ? Icons.light_mode

                  : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(25),

              decoration: BoxDecoration(

                gradient:
                    const LinearGradient(

                  colors: [

                    Colors.green,
                    Colors.teal,
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(30),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(

                    'Welcome Back 👋',

                    style: TextStyle(

                      color: Colors.white70,

                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    'Ready For Today Workout? 💪',

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 30,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(

                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      infoCard(

                        title: 'Calories',

                        value: '1840',

                        icon:
                            Icons.local_fire_department,
                      ),

                      infoCard(

                        title: 'Steps',

                        value: '7.2K',

                        icon:
                            Icons.directions_walk,
                      ),

                      infoCard(

                        title: 'Water',

                        value: '5 Cups',

                        icon:
                            Icons.water_drop,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Text(

              'Fitness Dashboard 📊',

              style: TextStyle(

                fontSize: 28,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            GridView.count(

              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,

              crossAxisSpacing: 20,

              mainAxisSpacing: 20,

              childAspectRatio: 1,

              children: [

                dashboardCard(

                  context: context,

                  title: 'Water Tracker',

                  icon:
                      Icons.water_drop,

                  color: Colors.blue,

                  page:
                      const WaterTrackerPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'Sleep Tracker',

                  icon:
                      Icons.bedtime,

                  color: Colors.indigo,

                  page:
                      const SleepTrackerPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'Step Counter',

                  icon:
                      Icons.directions_walk,

                  color: Colors.purple,

                  page:
                      const StepCounterPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'AI Coach',

                  icon:
                      Icons.smart_toy,

                  color:
                      Colors.deepPurple,

                  page:
                      const AICoachPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'Statistics',

                  icon:
                      Icons.bar_chart,

                  color:
                      Colors.green,

                  page:
                      const StatisticsPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'Rewards',

                  icon:
                      Icons.workspace_premium,

                  color:
                      Colors.amber,

                  page:
                      RewardsPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'Challenges',

                  icon:
                      Icons.emoji_events,

                  color:
                      Colors.red,

                  page:
                      const ChallengesPage(),
                ),

                dashboardCard(

                  context: context,

                  title: 'Community',

                  icon:
                      Icons.groups,

                  color:
                      Colors.teal,

                  page:
                      const CommunityPage(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget infoCard({

    required String title,

    required String value,

    required IconData icon,
  }) {

    return Column(

      children: [

        Icon(

          icon,

          color: Colors.white,

          size: 30,
        ),

        const SizedBox(height: 10),

        Text(

          value,

          style: const TextStyle(

            color: Colors.white,

            fontSize: 20,

            fontWeight:
                FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(

          title,

          style: const TextStyle(

            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget dashboardCard({

    required BuildContext context,

    required String title,

    required IconData icon,

    required Color color,

    required Widget page,
  }) {

    return InkWell(

      borderRadius:
          BorderRadius.circular(25),

      onTap: () {

        Navigator.push(

          context,

          MaterialPageRoute(

            builder:
                (context) => page,
          ),
        );
      },

      child: Container(

        decoration: BoxDecoration(

          color: color,

          borderRadius:
              BorderRadius.circular(25),

          boxShadow: [

            BoxShadow(

              color:
                  color.withOpacity(0.4),

              blurRadius: 10,

              offset:
                  const Offset(0, 5),
            ),
          ],
        ),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            Icon(

              icon,

              color: Colors.white,

              size: 50,
            ),

            const SizedBox(height: 20),

            Padding(

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 8,
              ),

              child: Text(

                title,

                textAlign:
                    TextAlign.center,

                style: const TextStyle(

                  color: Colors.white,

                  fontSize: 18,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}