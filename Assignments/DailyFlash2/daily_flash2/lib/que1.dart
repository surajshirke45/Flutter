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
        title: const Text("DailyFlash2"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.red,
              width: 2,
              style: BorderStyle.solid,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Question 1",
                  textAlign: TextAlign.center,
                ),
              ]),
        ),
      ),
    );
  }
}
