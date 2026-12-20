import 'package:flutter/material.dart';
import 'package:order_helper/demo_profile.dart';
import 'package:order_helper/login/components/my_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameController = TextEditingController();
  final firstLanguageController = TextEditingController();
  final secondLanguageController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    firstLanguageController.dispose();
    secondLanguageController.dispose();
    super.dispose();
  }

  void _continue() {
    final values = [usernameController.text, firstLanguageController.text,
      secondLanguageController.text].map((s) => s.trim()).toList();
    if (values.any((s) => s.isEmpty || s.length > 80)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Complete all fields (1–80 characters each).')));
      return;
    }
    DemoProfile.name = values[0];
    DemoProfile.firstLanguage = values[1];
    DemoProfile.secondLanguage = values[2];
    Navigator.pushReplacementNamed(context, 'home_page');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.deepPurple[200],
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Image.asset('lib/images/order simulator logo.png', width: 200, height: 150),
        const SizedBox(height: 20),
        Text('We help you order food!', style: TextStyle(color: Colors.deepPurple[700], fontSize: 16)),
        const SizedBox(height: 25),
        MyTextField(controller: usernameController, hintText: 'Username', obscureText: false),
        const SizedBox(height: 10),
        MyTextField(controller: firstLanguageController, hintText: 'First Language', obscureText: false),
        const SizedBox(height: 10),
        MyTextField(controller: secondLanguageController, hintText: 'Second Language', obscureText: false),
        const SizedBox(height: 25),
        ElevatedButton(onPressed: _continue, child: const Text('Continue')),
        const SizedBox(height: 20),
        const Text('Demo profile • stored only during this session'),
      ]),
    ))),
  );
}
