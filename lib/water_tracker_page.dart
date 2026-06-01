import 'package:flutter/material.dart';

class WaterTrackerPage extends StatefulWidget {

  const WaterTrackerPage({
    super.key,
  });

  @override
  State<WaterTrackerPage> createState() =>
      _WaterTrackerPageState();
}

class _WaterTrackerPageState
    extends State<WaterTrackerPage> {

  int cups = 0;

  final int goal = 8;

  @override
  Widget build(BuildContext context) {

    double progress =
        cups / goal;

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Water Tracker 💧',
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

                    Colors.blue,
                    Colors.lightBlueAccent,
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

                    Icons.water_drop,

                    color: Colors.white,

                    size: 80,
                  ),

                  const SizedBox(height: 20),

                  Text(

                    '$cups / $goal Cups',

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 35,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  LinearProgressIndicator(

                    value: progress,

                    minHeight: 15,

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

                    '${(progress * 100).toInt()}% Completed',

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            Expanded(

              child: GridView.builder(

                itemCount: goal,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(

                  crossAxisCount: 4,

                  crossAxisSpacing: 20,

                  mainAxisSpacing: 20,
                ),

                itemBuilder:
                    (context, index) {

                  bool filled =
                      index < cups;

                  return Container(

                    decoration: BoxDecoration(

                      color:

                          filled

                              ? Colors.blue

                              : Colors.grey.shade300,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: const Icon(

                      Icons.water_drop,

                      color: Colors.white,

                      size: 40,
                    ),
                  );
                },
              ),
            ),

            Row(

              children: [

                Expanded(

                  child: ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.red,

                      minimumSize:
                          const Size(
                        0,
                        60,
                      ),

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),

                    onPressed: () {

                      if (cups > 0) {

                        setState(() {

                          cups--;
                        });
                      }
                    },

                    child: const Icon(

                      Icons.remove,

                      color: Colors.white,

                      size: 35,
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(

                  child: ElevatedButton(

                    style:
                        ElevatedButton.styleFrom(

                      backgroundColor:
                          Colors.blue,

                      minimumSize:
                          const Size(
                        0,
                        60,
                      ),

                      shape:
                          RoundedRectangleBorder(

                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
                      ),
                    ),

                    onPressed: () {

                      if (cups < goal) {

                        setState(() {

                          cups++;
                        });
                      }
                    },

                    child: const Icon(

                      Icons.add,

                      color: Colors.white,

                      size: 35,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}