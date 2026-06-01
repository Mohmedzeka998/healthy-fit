import 'package:flutter/material.dart';

class StepCounterPage extends StatefulWidget {

  const StepCounterPage({
    super.key,
  });

  @override
  State<StepCounterPage> createState() =>
      _StepCounterPageState();
}

class _StepCounterPageState
    extends State<StepCounterPage> {

  int steps = 3200;

  final int goal = 10000;

  @override
  Widget build(BuildContext context) {

    double progress =
        steps / goal;

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Step Counter 👟',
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

                    Colors.purple,
                    Colors.deepPurple,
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

                    Icons.directions_walk,

                    color: Colors.white,

                    size: 90,
                  ),

                  const SizedBox(height: 20),

                  Text(

                    '$steps Steps',

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 38,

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

                    '${(progress * 100).toInt()}% Of Goal',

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

                itemCount: 12,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(

                  crossAxisCount: 3,

                  crossAxisSpacing: 20,

                  mainAxisSpacing: 20,
                ),

                itemBuilder:
                    (context, index) {

                  bool active =
                      index <
                      (steps / 1000);

                  return Container(

                    decoration: BoxDecoration(

                      color:

                          active

                              ? Colors.deepPurple

                              : Colors.grey.shade300,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: const Icon(

                      Icons.directions_walk,

                      color: Colors.white,

                      size: 45,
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

                      setState(() {

                        if (steps > 0) {

                          steps -= 500;
                        }
                      });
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
                          Colors.deepPurple,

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

                      setState(() {

                        steps += 500;
                      });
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