import 'package:flutter/material.dart';

class CheckInput extends StatefulWidget {
  const CheckInput({super.key});

  @override
  State<CheckInput> createState() => _CheckInputState();
}

class _CheckInputState extends State<CheckInput> {
  int _counter = 0;

  bool _isChecked = false;

  String gender = "Male";

  // void _toggleCheckbox() {
  //   setState(() {
  //     _isChecked = !_isChecked;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            // Center(child: Text("$_counter")),
            // SizedBox(
            //   height: 50,
            //   child: ElevatedButton(
            //     onPressed: () {},
            //     style: ButtonStyle(
            //       shadowColor: WidgetStateColor.resolveWith(
            //         (states) => states.contains(WidgetState.disabled)
            //             ? Colors.transparent
            //             : Colors.black,
            //       ),
            //       elevation: WidgetStatePropertyAll(10),
            //       shape: WidgetStatePropertyAll(
            //         RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(20),
            //         ),
            //       ),
            //       backgroundColor: WidgetStateProperty.resolveWith(
            //         (states) => states.contains(WidgetState.disabled)
            //             ? Colors.blue.withValues(alpha: 0.25)
            //             : Colors.blue,
            //       ),
            //     ),
            //     // style: TextButton.styleFrom(
            //     //   minimumSize: Size(double.infinity, 56),
            //     //   shadowColor: Colors.black.withValues(alpha: 0.25),
            //     //   elevation: 10,
            //     //   shape: RoundedRectangleBorder(
            //     //     borderRadius: BorderRadius.circular(16),
            //     //   ),
            //     // ),
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         Text(
            //           "Log In",
            //           style: TextStyle(fontFamily: "Poppins", fontSize: 16),
            //         ),
            //         SizedBox(width: 10),
            //         Icon(Icons.login),
            //       ],
            //     ),
            //   ),
            // ),

            // SizedBox(height: 30),
            // SizedBox(
            //   height: 56,
            //   child: TextButton(
            //     style: TextButton.styleFrom(
            //       minimumSize: Size(double.infinity, 56),
            //       backgroundColor: Colors.blue,
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(16),
            //       ),
            //     ),
            //     onPressed: () {},
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         Text(
            //           "Save",
            //           style: TextStyle(
            //             fontFamily: "Poppins",
            //             fontSize: 16,
            //             color: Colors.white,
            //           ),
            //         ),
            //         SizedBox(width: 10),
            //         Icon(Icons.save_outlined, color: Colors.white),
            //       ],
            //     ),
            //   ),
            // ),

            // SizedBox(height: 30),

            // IconButton(
            //   onPressed: () {
            //     print("Pressed");
            //   },
            //   icon: Icon(Icons.add, color: Colors.blue),
            // ),
            Checkbox(
              // activeColor: Colors.red,
              // autofocus: true,
              checkColor: const Color.fromARGB(255, 252, 249, 249),
              // fillColor: ,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2),
                side: BorderSide(width: 2),
              ),
              side: BorderSide(width: 2, color: Colors.red),

              value: _isChecked,
              onChanged: (value) {
                setState(() {
                  _isChecked = value ?? false;
                });
                print(value);
              },
            ),

            // button check value for checkbox
            ElevatedButton(
              onPressed: () {
                if(_isChecked) {
                  setState(() {
                    // _isChecked = false;
                    print("Saved");
                  });
                } else {
                  setState(() {
                    // _isChecked = true;
                    print("Not Saved");
                  });
                }
              },
              child: Row(children: [Text("Save"), Icon(Icons.save_outlined)]),
            ),

            Radio(value: null), // can not change value
            //Generic type
            RadioGroup<String>(
              onChanged: (value) {
                setState(() {
                  gender = value ?? "Male";
                  print(value);
                });
              },
              groupValue: gender,
              child: Row(
                children: [
                  Radio(value: "Male"),
                  Text("Male"),
                ],
              ),
            ),
            RadioGroup<String>(
              onChanged: (value) {
                setState(() {
                  gender = value ?? "Female";
                  print(value);
                });
              },
              groupValue: gender,
              child: Row(
                children: [
                  Radio(value: "Female"),
                  Text("Female"),
                ],
              ),
            ),
            RadioGroup<String>(
              onChanged: (value) {
                setState(() {
                  gender = value ?? "Other";
                  print(value);
                });
              },
              groupValue: gender,
              child: Row(
                children: [
                  Radio(value: "Other"),
                  Text("Other"),
                ],
              ),
            ),

            SizedBox(height: 50),


          // short syntax for checkbox
            RadioGroup<String>(
              onChanged: (value) {
                setState(() {
                  gender = value ?? "Male";
                  print(value);
                });
              },
              groupValue: gender,
              child: Column(
                children: [
                  Row(
                    children: [
                      Radio(value: "Male"),
                      Text("Male"),
                    ],
                  ),
                  Row(
                    children: [
                      Radio(value: "Female"),
                      Text("Female"),
                    ],
                  ),
                  Row(
                    children: [
                      Radio(value: "Other"),
                      Text("Other"),
                    ],
                  ),
                ],
              ),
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
