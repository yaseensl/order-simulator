import 'package:flutter/material.dart';
import 'package:order_helper/main.dart';
import 'package:order_helper/starbucks/starbucks_main.dart';
import 'route_names.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case RouteName.starbucks:
        return MaterialPageRoute(
            builder: (BuildContext context) => Starbucks());
      default:
        return MaterialPageRoute(
            builder: (BuildContext context) => const MainApp());
    }
  }
}
