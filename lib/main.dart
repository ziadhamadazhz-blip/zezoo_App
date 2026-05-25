import 'package:flutter/material.dart';
import 'package:flutter_application_5/comopnents/carousel_controller.dart';
import 'package:flutter_application_5/comopnents/custom_appbar.dart';
import 'package:flutter_application_5/screens/splash/home/home_screen.dart';
import 'package:flutter_application_5/screens/splash/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
