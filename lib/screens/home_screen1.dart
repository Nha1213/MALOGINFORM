import 'package:flutter/material.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int _counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
        child: Column(
        mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.account_circle),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("Name"), Text("Email")],
                ),
              ],
            ),

            SizedBox(height: 10),

            Container(
              color: Colors.amber,
              width: double.infinity,
              // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: 20,
              ),
              margin: EdgeInsets.all(20),
              alignment: Alignment.center,
              child: Text("Hello Flutter"),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _counter++;
          setState(() {});
          print(_counter);
        },
        label: Row(children: [Icon(Icons.add), Text("Add New")]),
      ),
    );
  }
}
