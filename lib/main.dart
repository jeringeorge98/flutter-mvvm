import 'package:flutter/material.dart';
import 'package:mvvm/repository/AuthRepository.dart';
import 'package:mvvm/ui/login/login_screen_viewmodels.dart';
import 'package:mvvm/ui/signup/user_viewmodel.dart';
import 'package:mvvm/ui/splash/splash_services.dart';
import 'package:mvvm/utils/routes.dart';
import 'package:mvvm/utils/routes_name.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SharedPreferencesServices()),
        Provider(create: (context) => SplashServices(context.read())),
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(repository: Authrepository()),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: RoutesName.splashScreen,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
