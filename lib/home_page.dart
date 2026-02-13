import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:order_helper/main_pages/profile/profile_screen.dart';
import 'package:order_helper/main_pages/stores/main_stores.dart';
import 'package:order_helper/main_pages/translate.dart';
import 'package:order_helper/sentence_generator/screens/home.dart';

class OrderHelperHomePage extends StatefulWidget {
  const OrderHelperHomePage({Key? key}) : super(key: key);

  @override
  State<OrderHelperHomePage> createState() => _OrderHelperHomePageState();
}

class _OrderHelperHomePageState extends State<OrderHelperHomePage> {
  int _selectedIndex = 0;

  void _navigateBottomBar(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
    //Home(),
    //Stores(),
    StoresHomeScreen(),
    Translate(),
    const SentenceGeneratorHomeScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],

      // bottom menu bar
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        color: Colors.deepPurple[400],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 20),
          child: GNav(
            backgroundColor: Colors.deepPurple.shade400,
            color: Colors.white,
            activeColor: Colors.white,
            tabBackgroundColor: Colors.deepPurple.shade300,
            gap: 8,

            // navigate to different pages
            onTabChange: (index) {
              _navigateBottomBar(index);
            },
            padding: const EdgeInsets.all(10),
            tabs: const [
              GButton(
                icon: Icons.store_mall_directory,
                text: 'Stores',
              ),
              GButton(
                icon: Icons.translate,
                text: 'Translate',
              ),
              GButton(
                icon: Icons.inventory,
                text: 'Generated Sentences',
              ),
              GButton(
                icon: Icons.manage_accounts_outlined,
                text: 'Account',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
