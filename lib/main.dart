import 'package:flutter/material.dart';
import 'home.dart';
import 'earn.dart';
import 'profile.dart';
import 'search.dart';
import 'userview.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SearchPage(), // 👈 Starts directly with HomeScreen
    );
  }
}
