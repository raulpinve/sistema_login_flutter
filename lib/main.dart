import 'package:flutter/material.dart';
import 'package:login/pages/auth_page.dart';
import 'package:login/pages/home_page.dart';
import 'package:provider/provider.dart';
import 'package:login/providers/auth_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider()..tryAutoLogin(),
      child: const MyApp(),
    )
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "JWT Login App",
      debugShowCheckedModeBanner: false,
      home: Consumer<AuthProvider>(
        builder: (context, auth, _){
          if(!auth.isLoggedIn){
            return const AuthPage();
          }
          return const HomePage();
        }
      )
    );
  }
}