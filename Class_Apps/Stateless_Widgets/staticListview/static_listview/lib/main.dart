import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("Device Width : ${MediaQuery.of(context).size.width}");
    print("Device Height ${MediaQuery.of(context).size.height}");
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "Static ListView",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w400,
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: ListView(
          scrollDirection: Axis.vertical,
          reverse: false,
          physics: const BouncingScrollPhysics(),
          children: [
            Image.network(
              "https://plus.unsplash.com/premium_photo-1661963200491-c9e52f12de89?w=700&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aW5kaWFuJTIwZm9ydHxlbnwwfHwwfHx8MA%3D%3D",
            ),
            const SizedBox(
              height: 30,
            ),
            const Icon(
              Icons.favorite,
              color: Colors.red,
              size: 40,
            ),
            const SizedBox(
              height: 20,
            ),
            const Row(
              children: [
                SizedBox(
                  width: 80,
                ),
                Text(
                  "Beautiful Image",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Image.network(
              "https://images.unsplash.com/photo-1717329162563-2f93e83cc717?w=700&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW5kaWFuJTIwZm9ydHxlbnwwfHwwfHx8MA%3D%3D",
            ),
            const SizedBox(
              height: 40,
            ),
            GestureDetector(
              onTap: () {
                print(" Button is Pressed");
              },
              child: Center(
                child: Container(
                  height: 40,
                  width: 170,
                  color: Colors.deepOrange,
                  child: const Text(
                    "       Press Me",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}
