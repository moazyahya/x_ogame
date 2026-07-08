import 'package:flutter/material.dart';
import 'package:x_ogame/game_page.dart';
import 'package:x_ogame/user_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        UserPage.routeName: (context) => UserPage(),
        GamePage.routeName: (context) => GamePage(),
      },
      debugShowCheckedModeBanner: false,
      initialRoute: UserPage.routeName,
    );
  }
}
