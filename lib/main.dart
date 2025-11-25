import 'package:flutter/material.dart';
import 'package:lab2/screens/byCategory.dart';
import '../screens/home.dart';
import '../screens/mealDetail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      initialRoute: '/',
      routes: {
        "/": (context) => const MyHomePage(title:"HomePage"),
        "/byCategory":(context) => const byCategory(),
        "/detail": (context) => const DetailPage(),
      },
    );
  }
}