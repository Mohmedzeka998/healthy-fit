import 'package:flutter/material.dart';

import 'services/auth_service.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {

  const RegisterPage({
    super.key,
  });

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  bool isLoading = false;

  Future<void> register() async {

    if (

        emailController.text.isEmpty ||

        passwordController.text.isEmpty ||

        confirmPasswordController
            .text
            .isEmpty

    ) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            'Please fill all fields',
          ),
        ),
      );

      return;
    }

    if (

        passwordController.text !=

        confirmPasswordController.text

    ) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(

          content: Text(
            'Passwords do not match',
          ),
        ),
      );

      return;
    }

    setState(() {

      isLoading = true;
    });

    await AuthService.register(

      email:
          emailController.text.trim(),

      password:
          passwordController.text.trim(),
    );

    setState(() {

      isLoading = false;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content: Text(
          'Account Created Successfully',
        ),
      ),
    );

    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder:
            (context) =>
                const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(25),

        child: Column(

          children: [

            const SizedBox(height: 80),

            const Icon(

              Icons.person_add,

              size: 100,

              color: Colors.green,
            ),

            const SizedBox(height: 20),

            const Text(

              'Create Account',

              style: TextStyle(

                fontSize: 35,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 50),

            TextField(

              controller:
                  emailController,

              decoration:
                  InputDecoration(

                labelText: 'Email',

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

            TextField(

              controller:
                  passwordController,

              obscureText: true,

              decoration:
                  InputDecoration(

                labelText: 'Password',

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

            TextField(

              controller:
                  confirmPasswordController,

              obscureText: true,

              decoration:
                  InputDecoration(

                labelText:
                    'Confirm Password',

                border:
                    OutlineInputBorder(

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                onPressed:
                    isLoading
                        ? null
                        : register,

                child:
                    isLoading

                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )

                        : const Text(

                            'Register',

                            style: TextStyle(
                              fontSize: 20,
                            ),
                          ),
              ),
            ),

            const SizedBox(height: 25),

            Row(

              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: [

                const Text(
                  'Already have account?',
                ),

                TextButton(

                  onPressed: () {

                    Navigator.pushReplacement(

                      context,

                      MaterialPageRoute(

                        builder:
                            (context) =>
                                const LoginPage(),
                      ),
                    );
                  },

                  child: const Text(
                    'Login',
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