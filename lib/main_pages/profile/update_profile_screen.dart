import 'package:flutter/material.dart';
import 'package:order_helper/demo_profile.dart';
import 'package:order_helper/main_pages/profile/image_string.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});
  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}
class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final _name = TextEditingController(text: DemoProfile.name);
  final _first = TextEditingController(text: DemoProfile.firstLanguage);
  final _second = TextEditingController(text: DemoProfile.secondLanguage);
  final _form = GlobalKey<FormState>();
  @override
  void dispose() { _name.dispose(); _first.dispose(); _second.dispose(); super.dispose(); }
  Widget field(String label, TextEditingController controller) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: TextFormField(controller: controller,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      validator: (v) => v == null || v.trim().isEmpty || v.trim().length > 80 ? 'Enter 1–80 characters' : null),
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(backgroundColor: Colors.deepPurple[300], title: const Text('Edit Profile')),
    body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Form(key: _form,
      child: Column(children: [
        Image.asset(tProfileImage, width: 120, height: 120),
        const SizedBox(height: 40),
        field('Name', _name), field('First Language', _first), field('Second Language', _second),
        ElevatedButton(onPressed: () {
          if (!_form.currentState!.validate()) return;
          DemoProfile.name = _name.text.trim();
          DemoProfile.firstLanguage = _first.text.trim();
          DemoProfile.secondLanguage = _second.text.trim();
          Navigator.pop(context);
        }, child: const Text('Save Profile')),
      ]),
    )),
  );
}
