import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title: const Text("Question 1"),
            centerTitle: true,
            backgroundColor: Colors.blue,
          ),
          body: Center(
            child: Container(
              height: 300,
              width: 300,
              color: Colors.blue,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(20),
              child: Image.asset(
                "assets/rohit.jpg",
              ),
            ),
          )),
    );
  }
}
