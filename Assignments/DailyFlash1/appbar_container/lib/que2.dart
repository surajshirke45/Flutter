import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(
                width: 50,
              ),
              Text("DailyFlash1"),
              Row(
                children: [
                  Icon(
                    Icons.mark_chat_read_outlined,
                    size: 30,
                    color: Colors.black,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Icon(
                    Icons.favorite_outline_rounded,
                    size: 30,
                    color: Colors.black,
                  ),
                ],
              )
            ],
          ),
          backgroundColor: Colors.blue,
        ),
      ),
    );
  }
}
