import 'package:flutter/material.dart';

import 'main_navigation_page.dart';

class SignupPage extends StatefulWidget {

  const SignupPage({
    super.key,
  });

  @override
  State<SignupPage> createState() =>
      _SignupPageState();
}

class _SignupPageState
    extends State<SignupPage> {

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  bool obscurePassword = true;

  bool obscureConfirmPassword =
      true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: SingleChildScrollView(

          padding:
              const EdgeInsets.all(
            20,
          ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              const SizedBox(height: 40),

              const Center(

                child: CircleAvatar(

                  radius: 60,

                  backgroundColor:
                      Colors.green,

                  child: Icon(
                    Icons.fitness_center,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(

                'Create Account 🔥',

                style: TextStyle(
                  fontSize: 34,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(

                'Join Healthy Fit today',

                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 50),

              TextField(

                controller:
                    nameController,

                decoration:
                    InputDecoration(

                  hintText:
                      'Full Name',

                  prefixIcon:
                      const Icon(
                    Icons.person,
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
                    emailController,

                keyboardType:
                    TextInputType
                        .emailAddress,

                decoration:
                    InputDecoration(

                  hintText: 'Email',

                  prefixIcon:
                      const Icon(
                    Icons.email,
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
                    passwordController,

                obscureText:
                    obscurePassword,

                decoration:
                    InputDecoration(

                  hintText:
                      'Password',

                  prefixIcon:
                      const Icon(
                    Icons.lock,
                  ),

                  suffixIcon:
                      IconButton(

                    onPressed: () {

                      setState(() {

                        obscurePassword =
                            !obscurePassword;
                      });
                    },

                    icon: Icon(

                      obscurePassword
                          ? Icons.visibility
                          : Icons
                              .visibility_off,
                    ),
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
                    confirmPasswordController,

                obscureText:
                    obscureConfirmPassword,

                decoration:
                    InputDecoration(

                  hintText:
                      'Confirm Password',

                  prefixIcon:
                      const Icon(
                    Icons.lock_outline,
                  ),

                  suffixIcon:
                      IconButton(

                    onPressed: () {

                      setState(() {

                        obscureConfirmPassword =
                            !obscureConfirmPassword;
                      });
                    },

                    icon: Icon(

                      obscureConfirmPassword
                          ? Icons.visibility
                          : Icons
                              .visibility_off,
                    ),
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

              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,
                height: 60,

                child: ElevatedButton(

                  onPressed: () {

                    if (passwordController
                            .text ==
                        confirmPasswordController
                            .text) {

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(

                        const SnackBar(

                          content: Text(
                            'Account Created Successfully 🔥',
                          ),
                        ),
                      );

                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder:
                              (context) =>
                                  MainNavigationPage(),
                        ),
                      );

                    } else {

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(

                        const SnackBar(

                          content: Text(
                            'Passwords do not match',
                          ),
                        ),
                      );
                    }
                  },

                  child: const Text(

                    'Create Account',

                    style: TextStyle(
                      fontSize: 22,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(

                child: TextButton(

                  onPressed: () {

                    Navigator.pop(
                      context,
                    );
                  },

                  child: const Text(
                    'Already have an account?',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}