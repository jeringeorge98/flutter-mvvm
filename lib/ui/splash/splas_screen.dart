import 'package:flutter/material.dart';
import 'package:mvvm/ui/splash/splash_services.dart';

class SplashScreen extends StatefulWidget {
  final SplashServices services;
  const SplashScreen({super.key, required this.services});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  _SplashScreenState();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.services.authenticateUser(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Splash Screen",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }
}
