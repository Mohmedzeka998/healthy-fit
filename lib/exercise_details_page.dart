import 'package:flutter/material.dart';

class ExerciseDetailsPage extends StatelessWidget {

  final String title;

  final String description;

  final String sets;

  final String reps;

  final IconData icon;

  const ExerciseDetailsPage({
    super.key,

    required this.title,

    required this.description,

    required this.sets,

    required this.reps,

    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(title),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(

              width: double.infinity,
              height: 250,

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

              child: Center(

                child: Icon(
                  icon,
                  size: 120,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              title,

              style: const TextStyle(
                fontSize: 34,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              description,

              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 35),

            Row(

              children: [

                Expanded(

                  child: infoCard(
                    title: 'Sets',
                    value: sets,
                    color: Colors.orange,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(

                  child: infoCard(
                    title: 'Reps',
                    value: reps,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            const Text(

              'Instructions 📋',

              style: TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            instructionTile(
              'Warm up before exercise',
            ),

            instructionTile(
              'Keep proper form',
            ),

            instructionTile(
              'Control your breathing',
            ),

            instructionTile(
              'Rest 60 sec between sets',
            ),

            const SizedBox(height: 40),

            SizedBox(

              width: double.infinity,
              height: 60,

              child: ElevatedButton(

                onPressed: () {},

                child: const Text(

                  'Start Exercise',

                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget infoCard({
    required String title,
    required String value,
    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(25),

      decoration: BoxDecoration(

        color: color.withOpacity(
          0.1,
        ),

        borderRadius:
            BorderRadius.circular(
          25,
        ),
      ),

      child: Column(

        children: [

          Text(
            value,

            style: TextStyle(
              fontSize: 32,
              fontWeight:
                  FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,

            style: const TextStyle(
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget instructionTile(
    String text,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 20,
      ),

      child: Row(

        children: [

          const CircleAvatar(

            backgroundColor:
                Colors.green,

            child: Icon(
              Icons.check,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Text(

              text,

              style: const TextStyle(
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}