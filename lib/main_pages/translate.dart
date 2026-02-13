import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class Translate extends StatefulWidget {
  @override
  _TranslateState createState() => _TranslateState();
}

class _TranslateState extends State<Translate> {
  String translated = 'Translation';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple[300],
          leading: const Icon(Icons.translate),
          title: const Text(
            'Translation',
            style: TextStyle(fontSize: 24),
          ),
          centerTitle: true,
        ),
        body: Card(
          margin: const EdgeInsets.all(12),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text('Your Language'),
              const SizedBox(height: 8),
              TextField(
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  hintText: 'Enter text',
                ),
                onChanged: (text) async {
                  final translator = GoogleTranslator();
                  Translation translation =
                      await translator.translate(text, from: 'auto', to: 'en');

                  setState(() {
                    translated = translation.text;
                  });
                },
              ),
              const Divider(height: 32),
              const Text('English (US)'),
              Text(
                translated,
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.purple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
}
