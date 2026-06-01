import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'edit_profile_page.dart';
import 'settings_page.dart';
import 'rewards_page.dart';
import 'login_page.dart';
import 'services/auth_service.dart';

class ProfilePage extends StatefulWidget {

  const ProfilePage({
    super.key,
  });

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState
    extends State<ProfilePage> {

  String name =
      'Healthy Fit User';

  String bio =
      'Fitness Enthusiast 🔥';

  File? profileImage;

  @override
  void initState() {

    super.initState();

    loadProfile();
  }

  Future<void> loadProfile() async {

    final prefs =
        await SharedPreferences.getInstance();

    setState(() {

      name =
          prefs.getString(
                'profileName',
              ) ??
              'Healthy Fit User';

      bio =
          prefs.getString(
                'profileBio',
              ) ??
              'Fitness Enthusiast 🔥';

      final imagePath =
          prefs.getString(
        'profileImage',
      );

      if (imagePath != null) {

        profileImage =
            File(imagePath);
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Profile 👤',
        ),
      ),

      body: RefreshIndicator(

        onRefresh: loadProfile,

        child: ListView(

          padding:
              const EdgeInsets.all(
            20,
          ),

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

                    Colors.green,
                    Colors.teal,
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(
                  30,
                ),
              ),

              child: Column(

                children: [

                  CircleAvatar(

                    radius: 55,

                    backgroundColor:
                        Colors.white,

                    backgroundImage:
                        profileImage != null

                            ? FileImage(
                                profileImage!,
                              )

                            : null,

                    child:
                        profileImage == null

                            ? const Icon(

                                Icons.person,

                                size: 60,

                                color:
                                    Colors.green,
                              )

                            : null,
                  ),

                  const SizedBox(height: 20),

                  Text(

                    name,

                    style: const TextStyle(

                      color: Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(

                    bio,

                    textAlign:
                        TextAlign.center,

                    style: const TextStyle(

                      color:
                          Colors.white70,

                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            Row(

              children: [

                Expanded(

                  child: statCard(

                    title:
                        'Workouts',

                    value: '48',

                    icon:
                        Icons.fitness_center,

                    color:
                        Colors.orange,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(

                  child: statCard(

                    title:
                        'Calories',

                    value:
                        '12K',

                    icon:
                        Icons.local_fire_department,

                    color: Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(

              children: [

                Expanded(

                  child: statCard(

                    title:
                        'Streak',

                    value:
                        '12 Days',

                    icon:
                        Icons.bolt,

                    color:
                        Colors.amber,
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(

                  child: statCard(

                    title:
                        'Level',

                    value:
                        'Pro',

                    icon:
                        Icons.workspace_premium,

                    color:
                        Colors.purple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            profileButton(

              context: context,

              title:
                  'Edit Profile',

              icon:
                  Icons.edit,

              color:
                  Colors.blue,

              onTap: () async {

                await Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:
                        (context) =>
                            const EditProfilePage(),
                  ),
                );

                loadProfile();
              },
            ),

            profileButton(

              context: context,

              title:
                  'Settings',

              icon:
                  Icons.settings,

              color:
                  Colors.deepPurple,

              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:
                        (context) =>
                            const SettingsPage(),
                  ),
                );
              },
            ),

            profileButton(

              context: context,

              title:
                  'Rewards',

              icon:
                  Icons.workspace_premium,

              color:
                  Colors.orange,

              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:
                        (context) =>
                            RewardsPage(),
                  ),
                );
              },
            ),

            profileButton(

              context: context,

              title:
                  'Logout',

              icon:
                  Icons.logout,

              color:
                  Colors.red,

              onTap: () async {

                await AuthService.logout();

                Navigator.pushAndRemoveUntil(

                  context,

                  MaterialPageRoute(

                    builder:
                        (context) =>
                            const LoginPage(),
                  ),

                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget statCard({

    required String title,

    required String value,

    required IconData icon,

    required Color color,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(25),

        boxShadow: [

          BoxShadow(

            color:
                Colors.grey.withOpacity(
              0.15,
            ),

            blurRadius: 10,
          ),
        ],
      ),

      child: Column(

        children: [

          Icon(

            icon,

            color: color,

            size: 45,
          ),

          const SizedBox(height: 15),

          Text(

            value,

            style: const TextStyle(

              fontSize: 24,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(

            title,

            style: const TextStyle(

              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget profileButton({

    required BuildContext context,

    required String title,

    required IconData icon,

    required Color color,

    required VoidCallback onTap,
  }) {

    return Container(

      margin:
          const EdgeInsets.only(
        bottom: 20,
      ),

      child: ListTile(

        onTap: onTap,

        shape:
            RoundedRectangleBorder(

          borderRadius:
              BorderRadius.circular(
            25,
          ),
        ),

        tileColor: color,

        leading: Icon(

          icon,

          color: Colors.white,
        ),

        title: Text(

          title,

          style: const TextStyle(

            color: Colors.white,

            fontSize: 20,

            fontWeight:
                FontWeight.bold,
          ),
        ),

        trailing: const Icon(

          Icons.arrow_forward_ios,

          color: Colors.white,
        ),
      ),
    );
  }
}