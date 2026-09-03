import 'package:flutter/material.dart';
import 'package:helloflutter/models/user.dart';
import 'package:helloflutter/routes/app_routes.dart';
import 'package:helloflutter/screens/list_view_screen.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscureText = true;

  final FocusNode _emailNode = FocusNode();

  void togglePassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  Future<void> saveCredential(User user) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString("token", user.token ?? "");
  }

  void signIn() async {
    final email = "Vathana@gmail.com";
    final password = "nha@123456";

    if (_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return;
    }

    if (_emailController.text.trim() == email &&
        _passwordController.text == password) {
      await saveCredential(
        User(token: "123asdafdasfsafasfdsafsadgdsafafssfaasfas6"),
      );
      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => Dialog(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Login Successfully!"),
                Lottie.asset(
                  "assets/lottie/success.json",
                  height: 100,
                  width: 100,
                ),
                ElevatedButton(
                  onPressed: () {
                    // Navigator.pushAndRemoveUntil(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (context) => const ListViewScreen(),
                    //   ),
                    //   (route) => false,
                    // );
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.home,
                      (route) => false,
                    );
                  },
                  child: const Text("Done"),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Login Failed!"),
                Lottie.asset(
                  "assets/lottie/error.json",
                  height: 100,
                  width: 100,
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Try Again"),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {
        //unfocus on keyboard when tap on screen
        FocusScope.of(context).requestFocus(FocusNode()),
      },
      child: Scaffold(
        appBar: AppBar(),
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 56, 89, 208),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                SizedBox(height: 10),

                Icon(Icons.lock_outline, size: 90, color: Colors.white),

                SizedBox(height: 10),

                Text(
                  "Welcome Back!",
                  style: TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Sign in to continue",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),

                SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(255, 90, 89, 89),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Form(
                        key: _formKey,

                        child: Column(
                          children: [
                            // TextField Email
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              focusNode: _emailNode,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value == null ||
                                    value.replaceAll(" ", "").isEmpty) {
                                  return "Please enter your email";
                                }
                                final emailRegex = RegExp(
                                  r"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$",
                                );
                                if (!emailRegex.hasMatch(value.trim())) {
                                  return "Please enter a valid email";
                                }
                                return null;
                              },
                              // autofocus: true,
                              decoration: InputDecoration(
                                hintText: "Email",
                                prefixIcon: const Icon(
                                  Icons.email,
                                  color: Colors.grey,
                                ),
                                filled: true,
                                fillColor: Color.fromARGB(255, 224, 224, 224),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () => _emailController.clear(),
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                        
                            SizedBox(height: 20),
                            // TextField Password
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscureText,
                              keyboardType: TextInputType.visiblePassword,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              validator: (value) {
                                if (value == null ||
                                    value.replaceAll(" ", "").isEmpty) {
                                  return "Please enter your password";
                                }
                                final passwordRegex = RegExp(
                                  r"^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$",
                                );
                                if (!passwordRegex.hasMatch(value)) {
                                  return "Please enter a valid password";
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                hintText: "Password",
                                prefixIcon: const Icon(
                                  Icons.lock,
                                  color: Colors.grey,
                                ),
                                filled: true,
                                fillColor: Color.fromARGB(255, 224, 224, 224),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide.none,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscureText
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () => {togglePassword()},
                                ),
                              ),
                            ),
                        
                            SizedBox(height: 15),
                            // ForgetPassword
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {},
                                  child: const Text("Forgot Password?"),
                                ),
                              ],
                            ),
                        
                            SizedBox(height: 10),
                        
                            // ElevatedButton
                            SizedBox(
                              width: double.infinity,
                              height: 55,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  if (_formKey.currentState != null &&
                                      _formKey.currentState!.validate()) {
                                    signIn();
                                  }
                                },
                                icon: Icon(Icons.login),
                                label: Text(
                                  "LOGIN",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  elevation: 8,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                              ),
                            ),
                        
                            SizedBox(height: 25),
                        
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Don't have an account?"),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    "Sign Up",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
