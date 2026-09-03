import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:helloflutter/helper/product_detail.dart';
import 'package:helloflutter/input_and_button/button_test.dart';
import 'package:helloflutter/input_and_button/input_test.dart';
import 'package:helloflutter/provider/app_provider.dart';
import 'package:helloflutter/screens/home_screen.dart';
import 'package:helloflutter/homeworkForm/login_form.dart';
import "package:helloflutter/input_and_button/check_input.dart";
import 'package:helloflutter/screens/home_screen1.dart';
import 'package:helloflutter/screens/home_screen2.dart';
import 'package:helloflutter/screens/list_view_screen.dart';
import 'package:helloflutter/screens/gesture_detector_view.dart'; 
import 'package:helloflutter/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:helloflutter/helper/product_detail.dart';
import "package:helloflutter/routes/app_routes.dart";
void main() {
  runApp(
    DevicePreview(
      builder: (context) {
        return MultiProvider(
          providers: providers,
          child: MyApp(),
        );
      }

    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      // home: SplashScreen(),
      initialRoute: AppRoutes.root,
      routes: {
        AppRoutes.root: (context) => SplashScreen(),
        AppRoutes.login: (context) => LoginForm(),
        AppRoutes.home: (context) => ListViewScreen(),
        // "/product-detail": (context) => ProductDetail(productDetailModel: ,),
      },

      theme: ThemeData(
        fontFamily: 'Poppins',
        primaryColor:  Color.fromARGB(255, 65, 118, 136),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBarTheme: AppBarThemeData(backgroundColor:  Color.fromARGB(255, 33, 90, 176)),
        // useMaterial3: false,
      ),
    );
  }
}
