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
  bool istap = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title: const Text("Question 3"),
            centerTitle: true,
            backgroundColor: Colors.blue,
          ),
          body: Center(
            child: GestureDetector(
              onTap: () {
                if (istap) {
                  istap = false;
                } else {
                  istap = true;
                }
                setState(() {});
              },
              child: Container(
                height: 300,
                width: 300,
                //color: Colors.blue,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: istap
                      ? Border.all(color: Colors.red, width: 15)
                      : Border.all(color: Colors.black, width: 15),
                  borderRadius: BorderRadius.circular(34),
                ),
              ),
            ),
          )),
    );
  }
}
