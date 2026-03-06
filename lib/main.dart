import 'package:flutter/material.dart';
import 'package:untitled6/Home.dart';
import 'Log_in.dart';
import 'Welcome.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Welcome(),
    );
  }
}
