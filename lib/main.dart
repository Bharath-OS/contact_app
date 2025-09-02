import 'package:flutter/material.dart';
import 'package:week12/Screens/splash.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashSreen()
    );
  }
}
