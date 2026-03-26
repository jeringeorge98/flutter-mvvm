import 'package:flutter/material.dart';
import 'package:mvvm/res/custom_button.dart';
import 'package:mvvm/ui/login/login_screen_viewmodels.dart';
import 'package:mvvm/utils/routes_name.dart';
import 'package:mvvm/utils/utils.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.viewmodel});
  final AuthViewModel viewmodel;

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController usercontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();

  bool _obscureFlag = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    passwordcontroller.dispose();
    usercontroller.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            TextFormField(
              focusNode: emailFocusNode,
              controller: usercontroller,
              decoration: InputDecoration(
                hintText: "Email",
                contentPadding: EdgeInsets.all(10),
                prefixIcon: Icon(Icons.email),
              ),
              onFieldSubmitted: (value) => {
                Utils.changeFocus(context, emailFocusNode, passwordFocusNode),
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              focusNode: passwordFocusNode,
              controller: passwordcontroller,
              obscureText: _obscureFlag,
              obscuringCharacter: "*",
              decoration: InputDecoration(
                hintText: "Password",
                contentPadding: EdgeInsets.all(10),
                prefixIcon: Icon(Icons.password),
                suffixIcon: InkWell(
                  child: Icon(Icons.keyboard_hide_outlined),
                  onTap: () => {
                    setState(() {
                      _obscureFlag =
                          !_obscureFlag; // do not do for expensive widget,this will cause the entire widget tree to rebuild
                    }),
                  },
                ),
              ),
            ),
            SizedBox(height: size.height * 0.085),
            RoundButton(
              callback: () {
                if (validateForm(
                  usercontroller.value,
                  passwordcontroller.value,
                  context,
                )) {
                  widget.viewmodel.loginUser(
                    Map.of({
                      'email': usercontroller.text,
                      'password': passwordcontroller.text,
                    }),
                    context,
                  );
                }
              },
              loading: widget.viewmodel.loading,
              title: "Login",
            ),
            InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, RoutesName.signUpScreen),
              child: Text("Don't have an account ? SignUp"),
            ),
          ],
        ),
      ),
    );
  }

  bool validateForm(
    TextEditingValue user,
    TextEditingValue password,
    BuildContext context,
  ) {
    if (user.text.isEmpty) {
      Utils.showSnackBar("Email field is empty", context);
      return false;
    } else if (password.text.isEmpty) {
      Utils.showSnackBar("Password is empty", context);
      return false;
    } else if (password.text.length < 6) {
      Utils.showSnackBar(
        "Password length too small.Should be greater than 6 charachters",
        context,
      );
      return false;
    }
    return true;
  }
}
