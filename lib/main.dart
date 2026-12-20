import 'package:flutter/material.dart';
import 'package:order_helper/in_n_out/in_n_out_main.dart';
import 'package:order_helper/login/login_pages/login_page.dart';
import 'package:order_helper/starbucks/starbucks_main.dart';
import 'home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //debugShowCheckedModeBanner: false,
      //home: OrderHelperHomePage(),

      initialRoute: 'login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false),

      routes: {
        'login': (context) => LoginPage(),
        'home_page': (context) => const OrderHelperHomePage(),
        'starbucks': (context) => const Starbucks(),
        'in_n_out': (context) => const In_N_Out(),
        //'home_page': (context) => const ChatGPT(),
      },
    );
  }
}
