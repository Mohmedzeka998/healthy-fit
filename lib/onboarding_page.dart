import 'package:flutter/material.dart';

import 'login_page.dart';

class OnboardingPage
    extends StatefulWidget {

  const OnboardingPage({
    super.key,
  });

  @override
  State<OnboardingPage>
      createState() =>
          _OnboardingPageState();
}

class _OnboardingPageState
    extends State<
        OnboardingPage> {

  final PageController
      pageController =
      PageController();

  int currentPage = 0;

  List<Map<String, dynamic>>
      onboardingData = [

    {
      'title':
          'Track Your Fitness 🔥',

      'description':
          'Monitor workouts, calories, sleep and progress easily.',

      'icon':
          Icons.fitness_center,

      'color':
          Colors.green,
    },

    {
      'title':
          'Healthy Meals 🍎',

      'description':
          'Discover healthy meals and nutrition plans.',

      'icon':
          Icons.restaurant,

      'color':
          Colors.orange,
    },

    {
      'title':
          'AI Fitness Coach 🤖',

      'description':
          'Get smart fitness advice and motivation everyday.',

      'icon':
          Icons.smart_toy,

      'color':
          Colors.deepPurple,
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Column(

          children: [

            Expanded(

              child: PageView.builder(

                controller:
                    pageController,

                itemCount:
                    onboardingData.length,

                onPageChanged:
                    (index) {

                  setState(() {

                    currentPage =
                        index;
                  });
                },

                itemBuilder:
                    (context, index) {

                  return Padding(

                    padding:
                        const EdgeInsets.all(
                      30,
                    ),

                    child: Column(

                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        CircleAvatar(

                          radius: 90,

                          backgroundColor:
                              onboardingData[
                                      index]
                                  ['color'],

                          child: Icon(

                            onboardingData[
                                    index]
                                ['icon'],

                            color:
                                Colors.white,

                            size: 90,
                          ),
                        ),

                        const SizedBox(
                          height: 50,
                        ),

                        Text(

                          onboardingData[
                                  index]
                              ['title'],

                          textAlign:
                              TextAlign.center,

                          style:
                              const TextStyle(

                            fontSize: 34,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 25,
                        ),

                        Text(

                          onboardingData[
                                  index]
                              ['description'],

                          textAlign:
                              TextAlign.center,

                          style:
                              const TextStyle(

                            fontSize: 20,

                            color:
                                Colors.grey,

                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Row(

              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: List.generate(

                onboardingData.length,

                (index) {

                  return AnimatedContainer(

                    duration:
                        const Duration(
                      milliseconds:
                          300,
                    ),

                    margin:
                        const EdgeInsets
                            .all(5),

                    width:
                        currentPage ==
                                index
                            ? 30
                            : 10,

                    height: 10,

                    decoration:
                        BoxDecoration(

                      color:
                          currentPage ==
                                  index
                              ? Colors
                                  .green
                              : Colors
                                  .grey,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 40),

            Padding(

              padding:
                  const EdgeInsets.all(
                20,
              ),

              child: SizedBox(

                width: double.infinity,
                height: 60,

                child: ElevatedButton(

                  onPressed: () {

                    if (currentPage ==
                        onboardingData
                                .length -
                            1) {

                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder:
                              (context) =>
                                  const LoginPage(),
                        ),
                      );

                    } else {

                      pageController.nextPage(

                        duration:
                            const Duration(
                          milliseconds:
                              400,
                        ),

                        curve:
                            Curves.easeInOut,
                      );
                    }
                  },

                  child: Text(

                    currentPage ==
                            onboardingData
                                    .length -
                                1
                        ? 'Get Started 🚀'
                        : 'Next',

                    style: const TextStyle(
                      fontSize: 22,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}