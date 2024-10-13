import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyInfo(),
    );
  }
}

class MyInfo extends StatefulWidget {
  const MyInfo({super.key});

  @override
  State<MyInfo> createState() => _MyInfoState();
}

class _MyInfoState extends State<MyInfo> {
  TextEditingController nameController1 = TextEditingController();
  TextEditingController companycontroller = TextEditingController();
  String? name;
  String? cmpname;
  List<Map> info = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "INFO",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ),
            TextField(
              controller: nameController1,
              style: const TextStyle(
                color: Colors.blueAccent,
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.justify,
              decoration: const InputDecoration(
                hintText: "Enter Your Name",
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.blueGrey,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.elliptical(18, 18)),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            TextField(
              controller: companycontroller,
              style: const TextStyle(
                color: Colors.blueAccent,
                fontSize: 30,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.justify,
              decoration: const InputDecoration(
                hintText: "Enter Your Dream Company",
                hintStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.blueGrey,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.elliptical(18, 18)),
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            GestureDetector(
              onTap: () {
                info.add({
                  "name": nameController1.text,
                  "cmpname": companycontroller.text,
                });
                nameController1.clear();
                companycontroller.clear();
                setState(() {});
              },
              child: Container(
                alignment: Alignment.center,
                height: 50,
                width: 200,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: Colors.blue,
                ),
                child: const Text(
                  " SUBMIT ",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Container(
              width: 200,
              color: Colors.amber,
              child: ListView.builder(
                  itemCount: info.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Text("Name: ${info[index]["name"]}"),
                        Text("Company Name: ${info[index]["cmpname"]}"),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
