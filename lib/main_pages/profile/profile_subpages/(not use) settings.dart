import 'package:flutter/material.dart';
import 'package:order_helper/main_pages/(not%20use)%20account.dart';

class Settings extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // top app bar
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: const Text('Settings'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.of(context)
              .pop(MaterialPageRoute(builder: (context) => AccountPage())),
        ),
      ),
    );
  }
}
