import 'package:flutter/material.dart';
import 'package:order_helper/login/components/my_button.dart';
import 'package:order_helper/login/components/my_textfield.dart';
import 'package:order_helper/login/components/square_tile.dart';
import 'package:firebase_database/firebase_database.dart';

class LoginPage extends StatefulWidget {
  LoginPage({Key? key}) : super(key: key);

  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // text editing controllers
  final usernameController = TextEditingController();
  final firstLanguageController = TextEditingController();
  final secondLanguageController = TextEditingController();
  //final userRepo = Get.put(UserRepository());

  late DatabaseReference dbRef;

  @override
  void initState() {
    super.initState();
    dbRef = FirebaseDatabase.instance.ref().child('Users');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // logo
              Image.asset(
                'lib/images/order simulator logo.png',
                width: 200,
                height: 150,
              ),

              const SizedBox(height: 20),

              // welcome back, you've been missed!
              Text(
                'We help you order food!',
                style: TextStyle(
                  color: Colors.deepPurple[700],
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 25),

              // username textfield
              MyTextField(
                controller: usernameController,
                hintText: 'Username',
                obscureText: false,
              ),

              const SizedBox(height: 10),

              // first language textfield
              MyTextField(
                controller: firstLanguageController,
                hintText: 'First Language',
                obscureText: false,
              ),

              const SizedBox(height: 10),

              // Second language textfield
              MyTextField(
                controller: secondLanguageController,
                hintText: 'Second Language',
                obscureText: false,
              ),

              const SizedBox(height: 10),

              // forgot password?
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Forgot Password?',
                      style: TextStyle(color: Colors.deepPurple[600]),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // sign in button
              MaterialButton(
                onPressed: () {
                  Map<String, String> Users = {
                    'Username': usernameController.text,
                    'First Language': firstLanguageController.text,
                    'Second Language': secondLanguageController.text,
                  };

                  dbRef.push().set(Users);

                  Navigator.pushReplacementNamed(context, 'home_page');
                },
                child: Text('Continue'),
              ),

             // const SizedBox(height: 50),

              /* // or continue with
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.deepPurple[400],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Text(
                        'Or continue with',
                        style: TextStyle(color: Colors.deepPurple[700]),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.deepPurple[400],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // google + apple sign in buttons

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

              const Row(
              mainAxisAlignment: MainAxisAlignment.center,
             children: [
                  // google button
                  Container(
                    color: Colors.deepPurple[200],
                    child: const SquareTile(imagePath: 'lib/images/google.png'),
                  ),

                  const SizedBox(width: 25),

                  // apple button
                  Container(
                    color: Colors.deepPurple[200],
                    child: const SquareTile(imagePath: 'lib/images/apple.png'),
                  ),
                ],
              ),
*/
              const SizedBox(height: 50),

              // not a member? register now
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Not a member?',
                    style: TextStyle(color: Colors.deepPurple[700]),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Register now',
                    style: TextStyle(
                      color: Colors.yellow,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /*void createUser(UserModel user) {
    userRepo.createUser(user);
  }*/
}
