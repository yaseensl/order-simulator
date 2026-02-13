import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final Function()? onTap;

  const MyButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(25),
        margin: const EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color: Colors.deepPurple,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text(
            "Get Started",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}


/*
import 'package:flutter/material.dart';
import 'package:order_helper/account_pages/profile/model/user_model.dart';

class MyButton extends StatelessWidget {
  final Function(UserModel)?
      onTap; // Updated onTap to receive UserModel as an argument.

  // Text editing controllers for each input field.
  final TextEditingController nameController = TextEditingController();
  final TextEditingController firstLanguageController = TextEditingController();
  final TextEditingController secondLanguageController =
      TextEditingController();

  MyButton({Key? key, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final user = UserModel(
          name: nameController.text.trim(),
          firstLanguage: firstLanguageController.text.trim(),
          secondLanguage: secondLanguageController.text.trim(),
        );

        if (onTap != null) {
          onTap!(user); // Pass the UserModel to the onTap callback.
        }
      },
      child: Container(
        padding: const EdgeInsets.all(25),
        margin: const EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text(
            "Get Started",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
*/