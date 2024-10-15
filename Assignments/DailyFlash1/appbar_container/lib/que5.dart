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
          title: const Text("Question 5"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.vggFhcDaZAZ0BLI1MKgUzgHaD-&pid=Api&P=0&h=180"),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
            ],
          ),
        ),
      ),
    );
  }
}
