import 'package:flutter/material.dart';

class ButtonTest extends StatefulWidget {
  const ButtonTest({super.key});

  @override
  State<ButtonTest> createState() => _ButtonTestState();
}

class _ButtonTestState extends State<ButtonTest> {
  int _counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Center(child: Text("$_counter")),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  shadowColor: WidgetStateColor.resolveWith(
                    (states) => states.contains(WidgetState.disabled)
                        ? Colors.transparent
                        : Colors.black,
                  ),
                  elevation: WidgetStatePropertyAll(10),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.disabled)
                        ? Colors.blue.withValues(alpha: 0.25)
                        : Colors.blue,
                  ),
                ),
                // style: TextButton.styleFrom(
                //   minimumSize: Size(double.infinity, 56),
                //   shadowColor: Colors.black.withValues(alpha: 0.25),
                //   elevation: 10,
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(16),
                //   ),
                // ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Log In",
                      style: TextStyle(fontFamily: "Poppins", fontSize: 16),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.login),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),
            SizedBox(
              height: 56,
              child: TextButton(
                style: TextButton.styleFrom(
                  minimumSize: Size(double.infinity, 56),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Save",
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.save_outlined, color: Colors.white),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            IconButton(
              onPressed: () {
                print("Pressed");
              },
              icon: Icon(
                Icons.add,
                color: Colors.blue,
              ),
            )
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
