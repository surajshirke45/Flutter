import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: DailyFlash2(),
      ),
    );
  }
}

class DailyFlash2 extends StatefulWidget {
  const DailyFlash2({super.key});

  @override
  State<DailyFlash2> createState() => _DailyFlash2State();
}

class _DailyFlash2State extends State<DailyFlash2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text("Question2"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(75.0),
            child: Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(5),
                      topLeft: Radius.circular(5)),
                  border: Border.all(
                    color: Colors.orange,
                    width: 7,
                  )),
              child: const Text("Question 2"),
            ),
          ),
        ],
      ),
    );
  }
}
