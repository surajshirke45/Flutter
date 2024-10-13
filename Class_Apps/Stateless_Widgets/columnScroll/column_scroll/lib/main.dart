import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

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
          title: const Text(
            "Column with Scroll",
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w400,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            dragStartBehavior: DragStartBehavior.down,
            child: Column(
              children: [
                Image.network(
                    "https://www.theasianschool.net/blog/wp-content/uploads/2024/07/C.V.-Raman.jpg"),
                Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.cyanAccent,
                    border: Border.all(width: 5),
                    borderRadius: BorderRadius.circular(34),
                  ),
                ),
                Image.network(
                    "https://www.theasianschool.net/blog/wp-content/uploads/2024/07/A.P.J.-Abdul-Kalam.jpg"),
                Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                      color: Colors.green,
                      border: Border.all(width: 5),
                      borderRadius: BorderRadius.circular(145)),
                ),
                Image.network(
                    "https://www.theasianschool.net/blog/wp-content/uploads/2024/07/Vikram-Sarabhai.jpg"),
                Container(
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    border: const Border.symmetric(
                        horizontal: BorderSide(width: 5)),
                    borderRadius: BorderRadius.circular(34),
                  ),
                ),
                Image.network(
                    "https://www.theasianschool.net/blog/wp-content/uploads/2024/07/Homi-J.-Bhabha.jpg"),
                Container(
                  height: 200,
                  width: 200,
                  color: Colors.green,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
