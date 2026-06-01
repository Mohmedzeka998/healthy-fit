import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {

  const SettingsPage({
    super.key,
  });

  @override
  State<SettingsPage> createState() =>
      _SettingsPageState();
}

class _SettingsPageState
    extends State<SettingsPage> {

  bool notifications = true;

  bool workoutReminder = true;

  @override
  void initState() {

    super.initState();

    loadSettings();
  }

  Future<void> loadSettings() async {

    final prefs =
        await SharedPreferences.getInstance();

    setState(() {

      notifications =
          prefs.getBool(
                'notifications',
              ) ??
              true;

      workoutReminder =
          prefs.getBool(
                'workoutReminder',
              ) ??
              true;
    });
  }

  Future<void> saveSettings() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      'notifications',
      notifications,
    );

    await prefs.setBool(
      'workoutReminder',
      workoutReminder,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Settings ⚙️',
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            settingCard(

              title:
                  'Notifications',

              subtitle:
                  'Enable app notifications',

              icon:
                  Icons.notifications,

              value: notifications,

              onChanged: (value) async {

                setState(() {

                  notifications =
                      value;
                });

                await saveSettings();
              },
            ),

            const SizedBox(height: 20),

            settingCard(

              title:
                  'Workout Reminder',

              subtitle:
                  'Daily workout alerts',

              icon:
                  Icons.fitness_center,

              value:
                  workoutReminder,

              onChanged: (value) async {

                setState(() {

                  workoutReminder =
                      value;
                });

                await saveSettings();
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

              child: const Column(

                children: [

                  Icon(

                    Icons.health_and_safety,

                    color: Colors.white,

                    size: 70,
                  ),

                  SizedBox(height: 20),

                  Text(

                    'Healthy Fit',

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(

                    'Version 1.0.0',

                    style: TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 18,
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

  Widget settingCard({

    required String title,

    required String subtitle,

    required IconData icon,

    required bool value,

    required Function(bool)
        onChanged,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(25),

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

            width: 65,

            height: 65,

            decoration: BoxDecoration(

              color:
                  Colors.green
                      .withOpacity(
                0.15,
              ),

              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),

            child: Icon(

              icon,

              color: Colors.green,

              size: 35,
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

                  title,

                  style:
                      const TextStyle(

                    fontSize: 22,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Text(

                  subtitle,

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

          Switch(

            value: value,

            activeColor:
                Colors.green,

            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}