import 'package:flutter/material.dart';
import 'package:order_helper/sentence_generator/screens/home.dart';

class SentenceGenerator extends StatelessWidget {
  const SentenceGenerator({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SentenceGeneratorHomeScreen(),
    );
  }
}
