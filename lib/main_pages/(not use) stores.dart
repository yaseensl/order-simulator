import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showToast(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: Colors.black.withOpacity(0.8),
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

class Stores extends StatefulWidget {
  @override
  _StoresState createState() => _StoresState();
}

class _StoresState extends State<Stores> {
  late FixedExtentScrollController controller;

  @override
  void initState() {
    super.initState();

    controller = FixedExtentScrollController();
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // top app bar
      appBar: AppBar(
        automaticallyImplyLeading: false, // Remove the back button
        backgroundColor: Colors.deepPurple[300],
        title: const Text(
          'Stores',
          style: TextStyle(fontSize: 24),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple[300],
        child: const Icon(Icons.arrow_forward),
        onPressed: () {
          final nextIndex = controller.selectedItem + 1;

          controller.animateToItem(
            nextIndex,
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
          );
        },
      ),
      body: ListWheelScrollView(
        controller: controller,
        itemExtent: 150,
        physics: const FixedExtentScrollPhysics(),
        //onSelectedItemChanged: (index) =>
        //showToast('Selected Item: ${index + 1}'),
        //squeeze: 1.1,

        //perspective: 0.009,
        //diameterRatio: 6,

        children: [
          Center(
            heightFactor: 200,
            widthFactor: 500,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, 'starbucks');
              },
              icon: const Icon(Icons.free_breakfast),
              label: const Text('Starbucks'),
              style: ElevatedButton.styleFrom(
                primary: Colors.lightGreen[900],
                fixedSize: const Size(300, 100),
              ),
            ),
          ),
          Center(
            heightFactor: 200,
            widthFactor: 500,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, 'in_n_out');
              },
              icon: const Icon(Icons.fastfood),
              label: const Text('In-N-Out'),
              style: ElevatedButton.styleFrom(
                primary: Colors.red[900],
                fixedSize: const Size(300, 100),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(int index) => Container(
        height: 200,
        width: 500,
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, 'starbucks');
          },
          icon: const Icon(Icons.free_breakfast),
          label: const Text('Starbucks'),
          style: ElevatedButton.styleFrom(
            primary: Colors.lightGreen[900],
            fixedSize: const Size(300, 100),
          ),
        ),
      );
}
