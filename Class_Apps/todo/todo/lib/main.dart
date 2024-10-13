import "package:flutter/material.dart";
import "package:flutter/widgets.dart";

void main() {
  runApp(const MainApp());

}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override  
  Widget build(BuildContext context){
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: To_Do_List(),
    );
  }
}
class To_Do_List extends StatefulWidget {
  const To_Do_List({super.key});

  @override 
  State createState()=> _To_Do_ListState();
}

class _To_Do_ListState extends State {

  List colorList = [
    Color.fromRGBO(250, 232, 232,1),
    Color.fromRGBO(232, 237, 250,1),
    Color.fromRGBO(250, 247, 232,1),
    Color.fromRGBO(250, 232, 250,1),
  ];
  @override 
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("To-do list",
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          ),
        ),
        backgroundColor: Color.fromRGBO(2, 167, 177, 1),
      ),
      body: Padding(
        padding:const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 15,
        ), 
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: 12,
          itemBuilder: (BuildContext context ,int index){
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 20
              ),
              child: Container(
                //height: 120,
               // width: 330,
               margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: colorList[index % colorList.length],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 52,
                            width: 52,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: const Icon(Icons.image,
                            color: Colors.grey,
                            size: 22,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                           const Column(
                            children: [
                              SizedBox(
                                width:243,
                                height: 15,
                                child: Text(
                                  "Lorem Ipsum is simply setting industry",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromRGBO(0, 0, 0, 1),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                               SizedBox(
                                width: 243,
                                height: 44,
                                child: Text(
                                  "Simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
                                  style: TextStyle(
                                   fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(84, 84, 84, 1),
                                  ),
                                ),
                              ),
                           
                            ],
                          ),

                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                         children:[
                          const Padding(
                            padding:  EdgeInsets.all(10.0),
                            child:  Text(
                              "10 JULY 2024",
                              style:TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: Color.fromRGBO(132, 132, 132, 1),
                              )
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {}, 
                            icon: const Icon(Icons.edit,
                              color: Color.fromRGBO(0, 139, 148, 1),
                            ),
                          ),
                          IconButton(
                            onPressed: () {}, 
                            icon: const Icon(Icons.delete,
                              color: Color.fromRGBO(0, 139, 148, 1),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                )
              ),
            );
          }
      ),
     )
    );
  }
}