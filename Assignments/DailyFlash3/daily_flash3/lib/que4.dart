import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
        title: const Text("Question 4"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          height: 300,
          width: 300,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
              color: Color.fromARGB(255, 7, 255, 94),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(10, 10),
                  spreadRadius: 5,
                  blurRadius: 15,
                )
              ]),
        ),
      ),
    ));
  }
}
