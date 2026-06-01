import 'package:flutter/material.dart';

class BMIPage extends StatefulWidget {
  const BMIPage({super.key});

  @override
  State<BMIPage> createState() =>
      _BMIPageState();
}

class _BMIPageState
    extends State<BMIPage> {

  final heightController =
      TextEditingController();

  final weightController =
      TextEditingController();

  int age = 22;

  bool isMale = true;

  double result = 0;

  String status = '';

  Color statusColor = Colors.green;

  void calculateBMI() {

    double height = double.parse(
          heightController.text,
        ) /
        100;

    double weight = double.parse(
      weightController.text,
    );

    setState(() {

      result =
          weight / (height * height);

      if (result < 18.5) {

        status = 'Underweight';

        statusColor = Colors.orange;

      } else if (result < 25) {

        status = 'Normal';

        statusColor = Colors.green;

      } else if (result < 30) {

        status = 'Overweight';

        statusColor = Colors.deepOrange;

      } else {

        status = 'Obese';

        statusColor = Colors.red;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'BMI Calculator 📊',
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

                gradient: const LinearGradient(

                  colors: [
                    Colors.green,
                    Colors.teal,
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
                    Icons.monitor_weight,
                    color: Colors.white,
                    size: 80,
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Calculate Your BMI',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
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

            TextField(

              controller:
                  heightController,

              keyboardType:
                  TextInputType.number,

              decoration:
                  InputDecoration(

                hintText:
                    'Enter Height (cm)',

                prefixIcon:
                    const Icon(
                  Icons.height,
                ),

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(

              controller:
                  weightController,

              keyboardType:
                  TextInputType.number,

              decoration:
                  InputDecoration(

                hintText:
                    'Enter Weight (kg)',

                prefixIcon:
                    const Icon(
                  Icons.monitor_weight,
                ),

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(

              width: double.infinity,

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
                    color: Colors.grey
                        .withOpacity(
                      0.2,
                    ),

                    blurRadius: 10,
                  ),
                ],
              ),

              child: Row(

                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  const Text(
                    'Age',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  Row(

                    children: [

                      IconButton(

                        onPressed: () {

                          setState(() {

                            if (age > 1) {
                              age--;
                            }
                          });
                        },

                        icon: const Icon(
                          Icons.remove_circle,
                          color: Colors.red,
                        ),
                      ),

                      Text(
                        '$age',

                        style:
                            const TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      IconButton(

                        onPressed: () {

                          setState(() {

                            age++;
                          });
                        },

                        icon: const Icon(
                          Icons.add_circle,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,
              height: 60,

              child: ElevatedButton(

                onPressed: () {

                  if (heightController
                          .text
                          .isNotEmpty &&
                      weightController
                          .text
                          .isNotEmpty) {

                    calculateBMI();
                  }
                },

                child: const Text(
                  'Calculate BMI',

                  style: TextStyle(
                    fontSize: 22,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            if (result > 0)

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
                      'Your BMI',

                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Text(
                      result
                          .toStringAsFixed(
                        1,
                      ),

                      style: TextStyle(
                        fontSize: 55,
                        fontWeight:
                            FontWeight.bold,

                        color: statusColor,
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    Text(
                      status,

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                            FontWeight.bold,

                        color: statusColor,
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
            const EdgeInsets.all(20),

        decoration: BoxDecoration(

          color: selected
              ? Colors.green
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