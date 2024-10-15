import 'package:flutter/material.dart';

void main() {
  runApp(const que10());
}

class que10 extends StatelessWidget {
  const que10({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            title: const Text("Question 10"),
            centerTitle: true,
            backgroundColor: Colors.blue,
          ),
          body: Center(
            child: Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                color: Colors.deepOrange,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomRight: Radius.circular(25)),
              ),
            ),
          )),
    );
  }
}
