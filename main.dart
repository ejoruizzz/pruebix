import "package:flutter/material.dart";

import "home.dart";


//import "package:counter_app_2/screens/home_screen.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Menu Drawer App',
      home:MyHomePage()
    ); //MaterialApp
}
}