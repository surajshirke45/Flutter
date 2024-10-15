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
          title: const Text("Question 7"),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          reverse: true,
          child: Row(
            children: [
              const SizedBox(
                height: 100,
              ),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.vggFhcDaZAZ0BLI1MKgUzgHaD-&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.vggFhcDaZAZ0BLI1MKgUzgHaD-&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.vggFhcDaZAZ0BLI1MKgUzgHaD-&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.vggFhcDaZAZ0BLI1MKgUzgHaD-&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
              const Padding(padding: EdgeInsets.all(8.0)),
              Image.network(
                  "https://tse1.mm.bing.net/th?id=OIP.nZRrNTHSSgm9UMgDu5dAEQHaE9&pid=Api&P=0&h=180"),
            ],
          ),
        ),
      ),
    );
  }
}
