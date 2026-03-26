import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mvvm/data/models/login_response.dart';
import 'package:mvvm/repository/AuthRepository.dart';
import 'package:mvvm/ui/signup/user_viewmodel.dart';
import 'package:mvvm/utils/routes_name.dart';
import 'package:mvvm/utils/utils.dart';
import 'package:provider/provider.dart';

class AuthViewModel extends ChangeNotifier {
  bool _loading = false;

  final Authrepository repository;

  AuthViewModel({required this.repository});
  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> loginUser(dynamic data, BuildContext context) async {
    final userpreference = Provider.of<SharedPreferencesServices>(
      context,
      listen: false,
    );
    repository
        .signInUser(data)
        .then(
          (val) => {
            userpreference.saveUser(User(token: val['token'].toString())),
            Utils.showSnackBar("User logged in!", context),
            Navigator.pushNamed(context, RoutesName.homeScreen),
          },
        )
        .onError(
          (error, stackTrace) => {
            Utils.showSnackBar("Login Failed with error:$error!", context),
            if (kDebugMode) {print("Error: $error and stackTrace:$stackTrace")},
          },
        );
  }

  Future<void> registerUser(dynamic data, BuildContext context) async {
    setLoading(true);
    repository
        .registerUser(data)
        .then(
          (value) => {
            setLoading(false),
            Utils.showSnackBar("Login Succesfully", context),
            Navigator.pushNamed(context, RoutesName.homeScreen),
            if (kDebugMode) {print(value.toString())},
          },
        )
        .onError(
          (err, stackTrace) => {
            setLoading(false),
            if (kDebugMode)
              {
                Utils.showSnackBar("Login Failed", context),
                print(err.toString() + stackTrace.toString()),
              },
          },
        );
  }
}
