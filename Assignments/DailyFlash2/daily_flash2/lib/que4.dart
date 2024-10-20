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
        title: const Text("Question4"),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(75.0),
            child: Center(
              child: Container(
                height: 200,
                width: 200,
                decoration: const BoxDecoration(
                    color: Colors.purpleAccent,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    )),
                child: const Text("SURAJ SHIRKE"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
