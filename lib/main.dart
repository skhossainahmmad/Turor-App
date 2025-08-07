import 'package:flutter/material.dart';
import 'package:tutor_app/bottom_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tutor App",
      home: BottomBar(),
    );
  }
}
