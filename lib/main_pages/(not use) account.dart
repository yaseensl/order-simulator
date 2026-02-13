import 'package:flutter/material.dart';
import 'package:order_helper/main_pages/profile/profile_subpages/language.dart';
import 'package:order_helper/main_pages/profile/profile_subpages/saved.dart';
import 'package:order_helper/main_pages/profile/profile_screen.dart';
import 'package:order_helper/main_pages/profile/profile_subpages/(not%20use)%20settings.dart';

class AccountPage extends StatefulWidget {
  //AccountPage({required Key key}) : super(key: key);

  @override
  _AccountPageState createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xffffffff),
      child: ListView(
        padding: const EdgeInsets.all(12),
        physics: const BouncingScrollPhysics(),
        children: [
          Container(height: 35),
          userTile(/*user*/),
          divider(),
          colorTiles(context),
          //divider(),
          //bwTiles(),
        ],
      ),
    );
  }
}

Widget userTile(/*UserModel user*/) {
  String imagePath = 'lib/images/profile_icon.png';
  return ListTile(
    leading: CircleAvatar(
      backgroundImage: AssetImage(imagePath),
    ),
    title: Text(
      "Name", //user.name,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
      ),
    ),
    subtitle: const Text("English Learner"),
  );
}

Widget divider() {
  return const Padding(
    padding: EdgeInsets.all(8.0),
    child: Divider(
      thickness: 1.5,
    ),
  );
}

Widget colorTiles(BuildContext context) {
  return Column(
    children: [
      colorTile(
        Icons.person_outline,
        Colors.deepPurple,
        "Profile",
        () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        },
      ),
      colorTile(
        Icons.settings_outlined,
        Colors.blue,
        "settings",
        () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => Settings()),
          );
        },
      ),
      colorTile(
        Icons.language,
        Colors.pink,
        "Language",
        () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => Language()),
          );
        },
      ),
      colorTile(
        Icons.favorite_border,
        Colors.orange,
        "Love",
        () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => Saved()),
          );
        },
      ),
    ],
  );
}

Widget colorTile(
    IconData icon, Color color, String text, VoidCallback onPressed,
    {bool blackAndWhite = false}) {
  Color pickedColor = const Color(0xfff3f4fe);
  return TextButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      primary: blackAndWhite ? pickedColor : color.withOpacity(0.09),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    child: ListTile(
      leading: Container(
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing:
          const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 20),
    ),
  );
}

/*
Widget bwTiles() {
  return Column(
    children: [
      bwTile(Icons.info_outline, "FAQs"),
      bwTile(Icons.border_color_outlined, "Handbook"),
      bwTile(Icons.textsms_outlined, "community"),
    ],
  );
}

Widget bwTile(IconData icon, String text) {
  return colorTile(icon, Colors.black, text, blackAndWhite: true);
}
*/