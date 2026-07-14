import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        alignment: Alignment.center,
        color: const Color.fromARGB(255, 127, 94, 192),
        child: Text(
          "$_counter",
          style: TextStyle(fontSize: 24, color: Colors.white),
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
