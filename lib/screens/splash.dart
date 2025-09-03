import 'package:flutter/material.dart';
import 'package:week12/Screens/home.dart';
import 'package:week12/Screens/login.dart';
import 'package:week12/Screens/register.dart';
import 'package:week12/AppStorage/local_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkStatus();
  }

  void _checkStatus() async {
    await Future.delayed(Duration(seconds: 2));
    bool isLogged = await LocalStorage.isLoggedIn;
    bool isRegistered = await LocalStorage.checkRegistered;
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            if (isLogged) {
              return HomeScreen();
            }
            else if(!isRegistered){
              return RegistrationScreen();
            }
            else{
              return LoginPage();
            }
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Contacts Manager",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            CircularProgressIndicator(
              color: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
