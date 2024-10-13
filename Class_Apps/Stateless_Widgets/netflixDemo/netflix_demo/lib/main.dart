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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          centerTitle: true,
          title: const Text(
            "NETFLIX",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              letterSpacing: 3,
              textBaseline: TextBaseline.alphabetic,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
        body: Container(
          color: Colors.black87,
          child: ListView.builder(
            itemCount: 5,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //ACTION MOVIES
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Action Movies",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 3,
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://static.mensup.fr/1/2022/03/photos/325088/zoom-le-meilleur-des-films-d-action-%C3%A0-voir-sur-netflix-.jpg",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://img.starbiz.com/resize/750x-/2019/12/31/war-5040.jpeg",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://assets-global.website-files.com/6009ec8cda7f305645c9d91b/6408f6e7b5811271dc883aa8_batman-min.png",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://i.pinimg.com/736x/3a/f3/92/3af392bd0f9b6f50a2647619157a2e88.jpg",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://i.pinimg.com/736x/ab/cd/2b/abcd2bc1b5c7bd44d986cea08704696d.jpg",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ],
                    ),
                  ),

                  //ROMANTIC MOVIES
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Animated Movies",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                      letterSpacing: 3,
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://i.pinimg.com/originals/33/2e/b2/332eb29d9ee03e32d0fa7771cfac9410.jpg",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://imgix.ranker.com/user_node_img/114/2268403/original/2268403-photo-u45?fit=crop&fm=pjpg&q=60&w=650&dpr=2",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://tse2.mm.bing.net/th?id=OIP.5ic_83N2158qFZWpARsGcQHaJD&pid=Api&P=0&h=180",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://i.pinimg.com/originals/90/c9/db/90c9db96cac0abd65472d11be57c4025.png",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          height: 300,
                          width: 200,
                          child: Image.network(
                            "https://i.pinimg.com/736x/ab/cd/2b/abcd2bc1b5c7bd44d986cea08704696d.jpg",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
