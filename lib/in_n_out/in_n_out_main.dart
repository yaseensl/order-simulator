import 'package:flutter/material.dart';
import 'package:order_helper/in_n_out/model/cart_model.dart';
import 'package:order_helper/in_n_out/pages/home_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const In_N_Out());
}

class In_N_Out extends StatelessWidget {
  const In_N_Out({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        //home: IntroScreen(),
        home: InNOutHomePage(),
      ),
    );
  }
}
