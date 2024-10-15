import "package:flutter/material.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Question 6 "),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
            
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.amber,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.blueGrey,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.brown,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.deepOrange,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.indigoAccent,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.deepPurple,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.lightGreen,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.yellowAccent,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.amber,
                  ),
                  Container(
                    height: 300,
                    width: 300,
                    color: Colors.blueGrey,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
