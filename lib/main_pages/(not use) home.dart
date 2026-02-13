import 'package:flutter/material.dart';
import 'package:order_helper/main_pages/profile/profile_subpages/saved.dart';

import 'profile/profile_subpages/language.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // top app bar
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[300],
        title: const Text(
          'Home Page',
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Container(
            color: Colors.deepPurple[200],
            child: ListView(
              children: [
                const DrawerHeader(
                  child: Center(
                      child: Text(
                    'Account',
                    style: TextStyle(fontSize: 35),
                  )),
                ),
                ListTile(
                    leading: const Icon(Icons.language),
                    title: const Text(
                      'Language',
                      style: TextStyle(fontSize: 20),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Language()));
                    }),
                ListTile(
                    leading: const Icon(Icons.bookmark_border),
                    title: const Text(
                      'Saved',
                      style: TextStyle(fontSize: 20),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => Saved()));
                    }),
              ],
            )),
      ),
    );
  }
}
