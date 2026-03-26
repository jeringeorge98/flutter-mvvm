import 'package:flutter/material.dart';
import 'package:mvvm/ui/signup/user_viewmodel.dart';
import 'package:mvvm/utils/routes_name.dart';

class SplashServices {
  final SharedPreferencesServices services;
  SplashServices(this.services);

  void authenticateUser(BuildContext context) async {
    final user = await services.getUser();

    if (user.token == null || user.token == '') {
      //not authenticated
      Future.delayed(Duration(seconds: 5));
      Navigator.pushNamed(context, RoutesName.loginScreen);
    } else {
      Future.delayed(Duration(seconds: 5));
      Navigator.pushNamed(context, RoutesName.homeScreen);
    }
  }
}
