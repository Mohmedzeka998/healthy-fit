import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() =>
      _NotificationsPageState();
}

class _NotificationsPageState
    extends State<NotificationsPage> {

  final List<Map<String, dynamic>>
      notifications = [

    {
      'title':
          'Workout Reminder 💪',

      'subtitle':
          'Time for your chest workout',

      'time': '10 min ago',

      'icon':
          Icons.fitness_center,

      'color': Colors.green,
    },

    {
      'title':
          'Drink Water 💧',

      'subtitle':
          'You need 2 more cups today',

      'time': '30 min ago',

      'icon':
          Icons.water_drop,

      'color': Colors.blue,
    },

    {
      'title':
          'Calories Goal 🔥',

      'subtitle':
          'You reached your calorie goal',

      'time': '1 hour ago',

      'icon':
          Icons.local_fire_department,

      'color': Colors.orange,
    },

    {
      'title':
          'Meal Reminder 🍗',

      'subtitle':
          'Don’t forget your protein meal',

      'time': '2 hours ago',

      'icon':
          Icons.restaurant,

      'color': Colors.red,
    },

    {
      'title':
          'Steps Goal 👟',

      'subtitle':
          'You completed 10,000 steps',

      'time': 'Today',

      'icon':
          Icons.directions_walk,

      'color': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Notifications 🔔',
        ),

        actions: [

          IconButton(

            onPressed: () {

              setState(() {

                notifications.clear();
              });
            },

            icon: const Icon(
              Icons.delete,
            ),
          ),
        ],
      ),

      body:
          notifications.isEmpty

              ? const Center(

                  child: Text(

                    'No Notifications',

                    style: TextStyle(
                      fontSize: 22,
                    ),
                  ),
                )

              : ListView.builder(

                  padding:
                      const EdgeInsets.all(
                    20,
                  ),

                  itemCount:
                      notifications.length,

                  itemBuilder:
                      (context, index) {

                    return notificationCard(

                      title:
                          notifications[
                              index]['title'],

                      subtitle:
                          notifications[
                                  index]
                              ['subtitle'],

                      time:
                          notifications[
                              index]['time'],

                      icon:
                          notifications[
                              index]['icon'],

                      color:
                          notifications[
                              index]['color'],
                    );
                  },
                ),
    );
  }

  Widget notificationCard({
    required String title,
    required String subtitle,
    required String time,
    required IconData icon,
    required Color color,
  }) {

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

      child: Row(

        children: [

          CircleAvatar(

            radius: 30,

            backgroundColor:
                color,

            child: Icon(
              icon,
              color: Colors.white,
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
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 6,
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

                const SizedBox(
                  height: 8,
                ),

                Text(
                  time,

                  style:
                      const TextStyle(
                    color:
                        Colors.black54,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
          ),
        ],
      ),
    );
  }
}