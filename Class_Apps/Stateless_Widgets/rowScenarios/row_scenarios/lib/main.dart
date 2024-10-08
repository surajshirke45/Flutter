import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("Device Width : ${MediaQuery.of(context).size.width}  ");
    print("Device Height : ${MediaQuery.of(context).size.height}  ");
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Row Scenarios",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Container(
          color: Colors.grey,
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                color: Colors.amber,
                height: 100,
                width: 100,
              )
            ],
          ),
        ),
      ),
    );
  }
}
