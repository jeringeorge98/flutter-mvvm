import 'package:flutter/material.dart';
import 'package:mvvm/ui/signup/user_viewmodel.dart';
import 'package:mvvm/utils/routes_name.dart';
import 'package:mvvm/utils/utils.dart';

class HomeScreen extends StatefulWidget {
  final SharedPreferencesServices viewmodel;

  const HomeScreen({super.key, required this.viewmodel});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          InkWell(
            onTap: () => {
              widget.viewmodel.remove(),
              Navigator.pushNamed(context, RoutesName.loginScreen),
              Utils.showSnackBar("Signed Out!", context),
            },
            child: Text("Sign Out"),
          ),
        ],
      ),
      body: SafeArea(child: Text('Home Screen')),
    );
  }
}
