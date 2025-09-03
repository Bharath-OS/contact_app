import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week12/Provider/app_provider.dart';
import 'package:week12/Provider/themes.dart';
import 'package:week12/Screens/splash.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ContactsProvider()),
        ChangeNotifierProvider(create: (_) => MyTheme()),
      ],
      child: MainScreen(),
    );
  }
}
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
  // final theme = context.watch<MyTheme>();
  final currentTheme = context.select<MyTheme, bool>((e)=>e.isDark);
    return MaterialApp(
      theme: currentTheme? MyTheme.lightTheme : MyTheme.darkTheme,
        home: SplashScreen()
    );
  }
}
