import 'package:bmi_app/bmi_page.dart';
import 'package:bmi_app/result_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const BmiPage(),
    );
  }
}

// ShadowContainer(
// child: Column(
// children: [
// Expanded(
// child: ListWheelScrollView.useDelegate(
// itemExtent: 50,
// childDelegate: ListWheelChildBuilderDelegate(
// builder: (context, index) {
// return Text(
// index.toString(),
// style: TextStyle(color: Colors.black),
// );
// },
// ),
// ),
// ),
// ],
// ),
// ),
