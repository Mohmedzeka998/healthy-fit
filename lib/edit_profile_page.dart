import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfilePage extends StatefulWidget {
const EditProfilePage({
super.key,
});

@override
State<EditProfilePage> createState() =>
_EditProfilePageState();
}

class _EditProfilePageState
extends State<EditProfilePage> {

final nameController =
TextEditingController();

final bioController =
TextEditingController();

File? profileImage;

@override
void initState() {
super.initState();
loadProfile();
}

Future<void> pickImage() async {

final picker = ImagePicker();

final pickedFile =
    await picker.pickImage(
  source: ImageSource.gallery,
);

if (pickedFile != null) {

  setState(() {

    profileImage =
        File(pickedFile.path);
  });
}

}

Future<void> loadProfile() async {

final prefs =
    await SharedPreferences.getInstance();

nameController.text =
    prefs.getString(
          'profileName',
        ) ??
        'Healthy Fit User';

bioController.text =
    prefs.getString(
          'profileBio',
        ) ??
        'Fitness Enthusiast 🔥';

final imagePath =
    prefs.getString(
  'profileImage',
);

if (imagePath != null) {

  setState(() {

    profileImage =
        File(imagePath);
  });
}

}

Future<void> saveProfile() async {

final prefs =
    await SharedPreferences.getInstance();

await prefs.setString(
  'profileName',
  nameController.text,
);

await prefs.setString(
  'profileBio',
  bioController.text,
);

if (profileImage != null) {

  await prefs.setString(
    'profileImage',
    profileImage!.path,
  );
}

if (!mounted) return;

ScaffoldMessenger.of(context)
    .showSnackBar(
  const SnackBar(
    content: Text(
      'Profile Updated ✅',
    ),
  ),
);

Navigator.pop(context);

}

@override
Widget build(BuildContext context) {

return Scaffold(

  appBar: AppBar(
    title: const Text(
      'Edit Profile ✏️',
    ),
  ),

  body: SingleChildScrollView(

    padding:
        const EdgeInsets.all(20),

    child: Column(

      children: [

        GestureDetector(

          onTap: pickImage,

          child: CircleAvatar(

            radius: 60,

            backgroundColor:
                Colors.green,

            backgroundImage:
                profileImage != null
                    ? FileImage(
                        profileImage!,
                      )
                    : null,

            child:
                profileImage == null
                    ? const Icon(
                        Icons.camera_alt,
                        size: 50,
                        color:
                            Colors.white,
                      )
                    : null,
          ),
        ),

        const SizedBox(height: 15),

        const Text(
          'Tap to change photo',
          style: TextStyle(
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 35),

        TextField(
          controller:
              nameController,
          decoration:
              InputDecoration(
            labelText:
                'Your Name',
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
              bioController,
          maxLines: 3,
          decoration:
              InputDecoration(
            labelText:
                'Your Bio',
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

          height: 60,

          child: ElevatedButton(

            style:
                ElevatedButton.styleFrom(

              backgroundColor:
                  Colors.green,

              shape:
                  RoundedRectangleBorder(

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),
            ),

            onPressed:
                saveProfile,

            child: const Text(

              'Save Profile',

              style: TextStyle(

                color: Colors.white,

                fontSize: 20,

                fontWeight:
                    FontWeight.bold,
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
