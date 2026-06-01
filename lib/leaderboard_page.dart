import 'package:flutter/material.dart';

class LeaderboardPage
    extends StatelessWidget {

  const LeaderboardPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final users = [

      {
        'name': 'Ahmed',
        'points': '5200 XP',
      },

      {
        'name': 'Sara',
        'points': '4800 XP',
      },

      {
        'name': 'Omar',
        'points': '4500 XP',
      },

      {
        'name': 'Mona',
        'points': '3900 XP',
      },
    ];

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Leaderboard 🏆',
        ),
      ),

      body: ListView.builder(

        padding:
            const EdgeInsets.all(
          20,
        ),

        itemCount: users.length,

        itemBuilder:
            (context, index) {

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

                  color: Colors.grey
                      .withOpacity(
                    0.2,
                  ),

                  blurRadius: 10,
                ),
              ],
            ),

            child: Row(

              children: [

                CircleAvatar(

                  backgroundColor:
                      Colors.green,

                  child: Text(

                    '${index + 1}',

                    style:
                        const TextStyle(

                      color:
                          Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(

                  child: Text(

                    users[index]['name']
                        as String,

                    style:
                        const TextStyle(

                      fontSize: 22,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                Text(

                  users[index]['points']
                      as String,

                  style: const TextStyle(

                    color: Colors.green,

                    fontWeight:
                        FontWeight.bold,

                    fontSize: 18,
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