import 'package:flutter/material.dart';
import 'package:mvvm/ui/home/home_screen.dart';
import 'package:mvvm/ui/login/login_screen.dart';
import 'package:mvvm/ui/login/login_screen_viewmodels.dart';
import 'package:mvvm/ui/signup/signup_screen.dart';
import 'package:mvvm/ui/splash/splas_screen.dart';
import 'package:mvvm/utils/routes_name.dart';
import 'package:provider/provider.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.homeScreen:
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              HomeScreen(viewmodel: context.read()),
        );
      case RoutesName.loginScreen:
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              LoginScreen(viewmodel: context.read<AuthViewModel>()),
        );
      case RoutesName.splashScreen:
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              SplashScreen(services: context.read()),
        );
      case RoutesName.signUpScreen:
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              SignupScreen(viewmodel: context.read()),
        );
      default:
        return MaterialPageRoute(
          builder: (BuildContext context) =>
              LoginScreen(viewmodel: context.read()),
        );
    }
  }
}
