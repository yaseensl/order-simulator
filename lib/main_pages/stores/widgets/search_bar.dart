import 'package:flutter/material.dart';

class StoresSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  const StoresSearchBar({
    Key? key,
    this.onChanged,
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
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: "Search",
          icon: Image.asset("lib/images/search.png"),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
