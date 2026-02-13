import 'package:flutter/material.dart';

class StoresSearchBar extends StatelessWidget {
  const StoresSearchBar({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 30),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(29.5),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search",
          icon: Image.asset("lib/images/search.png"),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
