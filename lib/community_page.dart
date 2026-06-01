import 'package:flutter/material.dart';

class CommunityPage extends StatelessWidget {
const CommunityPage({super.key});

@override
Widget build(BuildContext context) {

return Scaffold(

  appBar: AppBar(
    title: const Text(
      'Community',
    ),
  ),

  body: ListView(
    padding: const EdgeInsets.all(16),
    children: const [

      CommunityCard(
        user: 'Ahmed',
        message:
            'Completed a 5 km run today! 💪',
        icon:
            Icons.directions_run,
      ),

      CommunityCard(
        user: 'Sara',
        message:
            'Reached my daily water goal! 💧',
        icon:
            Icons.water_drop,
      ),

      CommunityCard(
        user: 'Mohamed',
        message:
            'Finished chest workout successfully 🔥',
        icon:
            Icons.fitness_center,
      ),

      CommunityCard(
        user: 'Lina',
        message:
            'Healthy breakfast completed 🥗',
        icon:
            Icons.restaurant,
      ),
    ],
  ),
);

}
}

class CommunityCard
extends StatelessWidget {

final String user;
final String message;
final IconData icon;

const CommunityCard({
super.key,
required this.user,
required this.message,
required this.icon,
});

@override
Widget build(BuildContext context) {

return Card(

  elevation: 4,

  margin:
      const EdgeInsets.only(
    bottom: 16,
  ),

  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(
      20,
    ),
  ),

  child: Padding(

    padding:
        const EdgeInsets.all(
      16,
    ),

    child: Row(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        CircleAvatar(
          radius: 28,
          child: Icon(icon),
        ),

        const SizedBox(width: 16),

        Expanded(

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Text(
                user,
                style:
                    const TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                message,
                style:
                    const TextStyle(
                  fontSize: 16,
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
