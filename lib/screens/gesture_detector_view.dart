import 'package:flutter/material.dart';

class GestureDetectorView extends StatelessWidget {
  const GestureDetectorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // GestureDetector
          Center(
            child: GestureDetector(
              onTap: () {
                print("Tapped");
              },
              onDoubleTap: () {
                print("Double Tapped");
              },
              onLongPress: () {
                print("Long Pressed");
              },
              onPanUpdate: (details) {
                print(details.delta);
              },
              child: Container(
                width: 300,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text("Click here"),
              ),
            ),
          ),
          SizedBox(height: 20),

          // InkWell
          Center(
            child: InkWell(
              onTap: () {
                print("Tapped");
              },
              onDoubleTap: () {
                print("Double Tapped");
              },
              onLongPress: () {
                print("Long Pressed");
              },
              child: Container(
                width: 300,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 2, 2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text("Click here"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
