import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:helloflutter/homeworkForm/login_form.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  bool _isExpanded = false;



 @override
  void initState() {
    super.initState();
    init();
  }

    void init() async{
      if(!mounted) return;
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      _isExpanded = true;
    });
    await Future.delayed(Duration(seconds: 2));
    if (!mounted) return;
    // Navigator.push(context, MaterialPageRoute(builder: (context) => LoginForm(),));
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginForm()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: AnimatedScale(
              duration: Duration(
                milliseconds: 1000,
              ),
              scale: _isExpanded ? 1.5 : 1.0 ,
              child: Image.asset(
                'assets/images/1.jpg',
                width: 100,
                height: 100,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              // child: CircularProgressIndicator(),
              // child: CupertinoActivityIndicator(),
              child: CircularProgressIndicator.adaptive(),
            ),
          ),
        ],
      ),
    );
  }
}
