import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Utils {
  static void toastMessage(String message) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: Colors.black,
      textColor: Colors.white,
    );
  }

  static Future<void> flushBarErrorMessage(
    String message,
    BuildContext context,
  ) async {
    showFlushbar(
      context: context,
      flushbar: await Flushbar(
        titleText: Text("Error"),
        titleColor: Colors.red,
        message: message,
        messageColor: Colors.white,
        backgroundColor: Colors.red,
        duration: Duration(seconds: 3),
      ).show(context),
    );
  }

  static dynamic showSnackBar(String message, BuildContext context) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  static void changeFocus(
    BuildContext context,
    FocusNode current,
    FocusNode next,
  ) {
    current.unfocus();
    FocusScope.of(context).requestFocus(next);
  }
}
