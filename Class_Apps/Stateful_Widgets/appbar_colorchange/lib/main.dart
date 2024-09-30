import 'package:flutter/material.dart';

void main() {
  runApp(const AppbarColorapp());
}

class AppbarColorapp extends StatefulWidget {
  const AppbarColorapp({super.key});

  @override
  State<AppbarColorapp> createState() => _AppbarColorappState();
}

class _AppbarColorappState extends State<AppbarColorapp> {
  bool colorChange = true;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "AppBar ChangeColor",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("AppBar ColorChange"),
          centerTitle: true,
          backgroundColor: (colorChange) ? Colors.blue : Colors.amber,
          elevation: 700,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Change AppBar Color"),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (colorChange) {
              colorChange = false;
            } else {
              colorChange = true;
            }
            setState(() {});
          },
          child: const Icon(Icons.change_circle),
        ),
      ),
    );
  }
}
