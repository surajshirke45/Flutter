import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  TextEditingController playernameController = TextEditingController();
  String? playerName;
  List<String> playernameList = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Players List",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: 2,
              wordSpacing: 5,
              decoration: TextDecoration.underline,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.purple,
        ),
        body: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.all(22.0),
              child: TextField(
                controller: playernameController,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w400,
                ),
                decoration: const InputDecoration(
                  hintText: "Enter Player Name ",
                  hintStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    color: Colors.blueGrey,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(5),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            GestureDetector(
              onTap: () {
                print("Add Data");

                playerName = playernameController.text.trim();
                print("Player Name : $playerName");

                if (playerName != "") {
                  playernameList.add(playerName!);

                  print("PlayerList length  ${playernameList.length}");
                  playernameController.clear();

                  setState(() {});
                }
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 5,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 50,
                    ),
                    Text(
                      "ADD DATA",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        letterSpacing: 2,
                        wordSpacing: 5,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    Icon(Icons.delete),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Container(
              padding: const EdgeInsets.all(20.0),
              width: 300,
              decoration: BoxDecoration(
                color: Colors.amber,
                border: Border.all(width: 0.5),
                borderRadius: const BorderRadius.all(Radius.circular(5)),
              ),
              child: ListView.builder(
                itemCount: playernameList.length,
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  return Text(
                    "Name : ${playernameList[index]} ",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 2,
                      wordSpacing: 5,
                      decoration: TextDecoration.underline,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
