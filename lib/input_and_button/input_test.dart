import 'package:flutter/material.dart';

class InputTest extends StatefulWidget {
  const InputTest({super.key});

  @override
  State<InputTest> createState() => _InputTestState();
}

class _InputTestState extends State<InputTest> {
  int _counter = 0;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;
  void togglePassword(){
    setState(() {
      _obscureText = !_obscureText;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Center(child: Text("$_counter")),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(            
                  child: Text("Email"),
                ),
              ],
            ),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey.withValues(alpha: 0.25),
                filled: true,
                hintText: "example@gmail.com",
                contentPadding: EdgeInsets.all(15),
                // labelText: "Email",
                prefixIcon: Icon(Icons.email),
                // suffixIcon: Icon(Icons.clear),
                suffixIcon: IconButton(
                  icon: Icon(Icons.clear),
                  onPressed: () {
                    _emailController.clear();
                  },
                ),
              )
            ),

            SizedBox(height: 10,),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Center(child: Text("password")),
              ],
            ),
            TextField(
              controller: _passwordController,
              keyboardType: TextInputType.visiblePassword,
              // obscutext is open or close password
              // it check true or false 
              obscureText: _obscureText,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey.withValues(alpha: 0.25),
                filled: true,
                hintText: "********",
                contentPadding: EdgeInsets.all(15),
                // labelText: "Email",
                prefixIcon: Icon(Icons.key_outlined),
                // suffixIcon: Icon(Icons.clear),
                suffixIcon: IconButton(
                  icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                  onPressed: () {
                    togglePassword();
                  },
                ),
              )
            ),

            SizedBox(height: 10,),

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
