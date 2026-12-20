import 'package:flutter/material.dart';
import 'package:order_helper/demo_profile.dart';
import 'package:order_helper/in_n_out/in_n_out_main.dart';
import 'package:order_helper/main_pages/stores/constants.dart';
import 'package:order_helper/main_pages/stores/widgets/category_card.dart';
import 'package:order_helper/main_pages/stores/widgets/search_bar.dart';
import 'package:order_helper/starbucks/starbucks_main.dart';

class mainStores extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Order Simulator',
      theme: ThemeData(
        fontFamily: "Cairo",
        scaffoldBackgroundColor: kBackgroundColor,
        textTheme: Theme.of(context).textTheme.apply(displayColor: kTextColor),
      ),
      home: StoresHomeScreen(),
    );
  }
}

class StoresHomeScreen extends StatefulWidget {
  @override
  State<StoresHomeScreen> createState() => _StoresHomeScreenState();
}

class _StoresHomeScreenState extends State<StoresHomeScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context)
        .size; //this gonna give us total height and with of our device
    return Scaffold(
      body: Stack(
        children: <Widget>[
          Container(
            height: size.height * .32,
            decoration: BoxDecoration(
              color: Colors.deepPurple[400],
              image: const DecorationImage(
                alignment: Alignment.centerLeft,
                image: AssetImage("lib/images/background cloud.png"),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 50),
                  Text(
                    "Good Morning \n${DemoProfile.name}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 15),
                  StoresSearchBar(onChanged: (value) => setState(() => query = value.trim().toLowerCase())),
                  const SizedBox(height: 20),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: .85,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: <Widget>[
                        if ("starbucks".contains(query)) CategoryCard(
                          title: "Starbucks",
                          svgSrc: "lib/images/starbucks_logo.png",
                          press: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => const Starbucks()),
                            );
                          },
                        ),
                        if ("in-n-out".contains(query)) CategoryCard(
                          title: "In-N-Out",
                          svgSrc: "lib/images/InNOut logo.png",
                          press: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => const In_N_Out()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
