import 'package:flutter/material.dart';

class CaloriesPage extends StatefulWidget {
  const CaloriesPage({super.key});

  @override
  State<CaloriesPage> createState() =>
      _CaloriesPageState();
}

class _CaloriesPageState
    extends State<CaloriesPage> {

  final ageController =
      TextEditingController();

  final heightController =
      TextEditingController();

  final weightController =
      TextEditingController();

  bool isMale = true;

  double calories = 0;

  String goal = '';

  void calculateCalories() {

    double weight = double.parse(
      weightController.text,
    );

    double height = double.parse(
      heightController.text,
    );

    int age = int.parse(
      ageController.text,
    );

    double bmr;

    if (isMale) {

      bmr =
          10 * weight +
          6.25 * height -
          5 * age +
          5;

    } else {

      bmr =
          10 * weight +
          6.25 * height -
          5 * age -
          161;
    }

    setState(() {

      calories = bmr * 1.55;

      if (calories < 2000) {

        goal = 'Cutting 🔥';

      } else if (calories < 2600) {

        goal = 'Maintenance ⚖️';

      } else {

        goal = 'Bulking 💪';
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Calories Calculator 🔥',
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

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
                    Colors.orange,
                    Colors.deepOrange,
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
                    Icons.local_fire_department,
                    color: Colors.white,
                    size: 80,
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Daily Calories',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Row(

              children: [

                Expanded(

                  child: genderCard(
                    title: 'Male',
                    icon: Icons.male,
                    selected: isMale,

                    onTap: () {

                      setState(() {

                        isMale = true;
                      });
                    },
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(

                  child: genderCard(
                    title: 'Female',
                    icon: Icons.female,
                    selected: !isMale,

                    onTap: () {

                      setState(() {

                        isMale = false;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            customField(
              controller:
                  ageController,
              hint: 'Age',
              icon: Icons.cake,
            ),

            const SizedBox(height: 20),

            customField(
              controller:
                  heightController,
              hint: 'Height (cm)',
              icon: Icons.height,
            ),

            const SizedBox(height: 20),

            customField(
              controller:
                  weightController,
              hint: 'Weight (kg)',
              icon:
                  Icons.monitor_weight,
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,
              height: 60,

              child: ElevatedButton(

                onPressed: () {

                  if (ageController
                          .text
                          .isNotEmpty &&
                      heightController
                          .text
                          .isNotEmpty &&
                      weightController
                          .text
                          .isNotEmpty) {

                    calculateCalories();
                  }
                },

                child: const Text(

                  'Calculate',

                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            if (calories > 0)

              Container(

                width: double.infinity,

                padding:
                    const EdgeInsets.all(
                  25,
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

                child: Column(

                  children: [

                    const Text(
                      'Your Calories',

                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Text(
                      calories
                          .toStringAsFixed(
                        0,
                      ),

                      style: const TextStyle(
                        fontSize: 55,
                        fontWeight:
                            FontWeight.bold,

                        color:
                            Colors.orange,
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Text(
                      goal,

                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight:
                            FontWeight.bold,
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

  Widget customField({
    required TextEditingController
        controller,
    required String hint,
    required IconData icon,
  }) {

    return TextField(

      controller: controller,

      keyboardType:
          TextInputType.number,

      decoration: InputDecoration(

        hintText: hint,

        prefixIcon: Icon(icon),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
            20,
          ),
        ),
      ),
    );
  }

  Widget genderCard({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        padding:
            const EdgeInsets.all(
          20,
        ),

        decoration: BoxDecoration(

          color: selected
              ? Colors.orange
              : Colors.white,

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

          children: [

            Icon(
              icon,

              size: 50,

              color: selected
                  ? Colors.white
                  : Colors.black,
            ),

            const SizedBox(height: 10),

            Text(
              title,

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,

                color: selected
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}