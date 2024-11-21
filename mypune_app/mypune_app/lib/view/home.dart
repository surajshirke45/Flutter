// import "dart:async";

// import "package:cloud_firestore/cloud_firestore.dart";
// import "package:firebase_auth/firebase_auth.dart";
// import "package:firebase_core/firebase_core.dart";
// import "package:flutter/material.dart";
// import "package:google_fonts/google_fonts.dart";
// import "package:mypune_app/view/Widgets/custom_nav_bar.dart";
// import "package:mypune_app/view/Widgets/my_drawer.dart";
// import "package:mypune_app/view/Widgets/news_topbar.dart";
// import "package:mypune_app/view/forum.dart";
// import "package:mypune_app/view/services.dart";

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const MyPuneApplication());
// }

// class MyPuneApplication extends StatelessWidget {
//   const MyPuneApplication({super.key});

//   @override
//   Widget build(BuildContext context) {
//     DateTime loginTime = DateTime.now();

//     return MaterialApp(
//       title: "MyPune",
//       home: HomePage(email: '', loginTime: loginTime),
//     );
//   }
// }

// class HomePage extends StatefulWidget {
//   final DateTime loginTime;
//   const HomePage({super.key, required String email, required this.loginTime});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _currentIndex = 0;
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

//   late ScrollController _scrollController;
//   late Timer _timer;

//   late String imageToShow;

//   late String greetingText;

//   get loginTime => widget.loginTime;

//   void _onNavTap(int index) {
//     if (index == 1) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const Services()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => Forum()),
//       );
//     }
//     setState(() {
//       _currentIndex = index;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     _scrollController = ScrollController();

//     greetingText = "Hello";
//     imageToShow = 'assets/images/afternoon2.jpg';

//     if (widget.loginTime.hour >= 5 && widget.loginTime.hour < 12) {
//       imageToShow = 'assets/images/morning1.jpg';
//       greetingText = "Good Morning 😊";
//     } else if (widget.loginTime.hour >= 12 && widget.loginTime.hour < 16) {
//       imageToShow = 'assets/images/afternoon2.jpg';
//       greetingText = "Good Afternoon 😊";
//     } else if (widget.loginTime.hour >= 16 && widget.loginTime.hour < 19) {
//       imageToShow = 'assets/images/eve.jpg';
//       greetingText = "Good Evening 😊";
//     } else {
//       imageToShow = 'assets/images/night1.jpg';
//       greetingText = "Good Night 😊";
//     }

//     _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
//       if (_scrollController.hasClients) {
//         double maxScroll = _scrollController.position.maxScrollExtent;
//         double currentScroll = _scrollController.offset;
//         if (currentScroll >= maxScroll) {
//           _scrollController.jumpTo(0);
//         } else {
//           _scrollController.animateTo(
//             currentScroll + MediaQuery.of(context).size.width,
//             duration: const Duration(seconds: 1),
//             curve: Curves.easeInOut,
//           );
//         }
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   Future<String> getNAME() async {
//     User? user = FirebaseAuth.instance.currentUser;
//     if (user != null) {
//       DocumentSnapshot doc = await FirebaseFirestore.instance
//           .collection('users')
//           .doc(user.uid)
//           .get();
//       if (doc.exists) {
//         return doc['name'];
//       }
//     }
//     return 'User  ';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _scaffoldKey,
//       drawer: Mydrawer(email: '', loginTime: loginTime),
//       body: Column(
//         children: [
//           SizedBox(
//             height: 200,
//             child: Stack(children: [
//               Container(
//                 decoration: BoxDecoration(
//                   border: Border(
//                     bottom: BorderSide(
//                       width: 2.7,
//                       color: Colors.purple.shade300,
//                     ),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.red.withOpacity(0.3),
//                       spreadRadius: 0,
//                       blurRadius: 8,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: Image.asset(
//                   imageToShow,
//                   fit: BoxFit.cover,
//                   width: MediaQuery.of(context).size.width,
//                 ),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 8, vertical: 25),
//                     child: Row(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             _scaffoldKey.currentState?.openDrawer();
//                           },
//                           child: Container(
//                             width: 45,
//                             height: 45,
//                             decoration: BoxDecoration(
//                               border:
//                                   Border.all(width: 1.5, color: Colors.white),
//                               shape: BoxShape.circle,
//                               image: const DecorationImage(
//                                 image: AssetImage("assets/images/profile.jpg"),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         const Icon(
//                           Icons.location_on_outlined,
//                           color: Colors.white,
//                           size: 30,
//                         ),
//                         const Spacer(),
//                         const Icon(
//                           color: Colors.white,
//                           Icons.search_outlined,
//                           size: 30,
//                         ),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                         const Icon(
//                           color: Colors.white,
//                           Icons.circle_notifications,
//                           size: 30,
//                         ),
//                         const SizedBox(
//                           width: 10,
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 30,
//                   ),
//                   FutureBuilder<String>(
//                     future: getNAME(),
//                     builder:
//                         (BuildContext context, AsyncSnapshot<String> snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         return CircularProgressIndicator(
//                           color: Colors.white,
//                         );
//                       } else if (snapshot.hasError) {
//                         return Text('Error: ${snapshot.error}');
//                       } else {
//                         return Padding(
//                           padding: const EdgeInsets.only(left: 10),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 greetingText,
//                                 style: GoogleFonts.quicksand(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w900,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               Text(
//                                 snapshot.data!,
//                                 style: GoogleFonts.quicksand(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w900,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }
//                     },
//                   ),
//                 ],
//               ),
//             ]),
//           ),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.only(
//                 top: 5,
//                 left: 8,
//                 right: 8,
//                 bottom: 10,
//               ),
//               child: Column(
//                 children: [
//                   SingleChildScrollView(
//                     controller: _scrollController,
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width,
//                           height: 180,
//                           child: Image.asset(
//                             "assets/images/pic1.jpg",
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width,
//                           height: 180,
//                           child: Image.asset(
//                             "assets/images/pic5.jpg",
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width,
//                           height: 180,
//                           child: Image.asset(
//                             "assets/images/pic3.jpg",
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width,
//                           height: 180,
//                           child: Image.asset(
//                             "assets/images/pic2.jpg",
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width,
//                           height: 180,
//                           child: Image.asset(
//                             "assets/images/pic4.jpg",
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width,
//                           height: 180,
//                           child: Image.asset(
//                             "assets/images/pic6.jpg",
//                             fit: BoxFit.fill,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   Row(
//                     children: [
//                       Container(
//                         height: 25,
//                         width: 5,
//                         color: Colors.deepPurple,
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       Text(
//                         "News Feed",
//                         style: GoogleFonts.quicksand(
//                           fontSize: 20,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),

 

//                   NewsTopbar(),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Expanded(
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           for (int i = 0; i < 4; i++)
//                             Column(
//                               children: [
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceAround,
//                                   children: [
//                                     Container(
//                                       height: 200,
//                                       width: 100,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         image: const DecorationImage(
//                                           image: AssetImage(
//                                             "assets/images/art.jpg",
//                                           ),
//                                           fit: BoxFit.cover,
//                                         ),
//                                       ),
//                                     ),
//                                     Container(
//                                       height: 200,
//                                       width: 100,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         image: const DecorationImage(
//                                           image: AssetImage(
//                                             "assets/images/pmc.jpg",
//                                           ),
//                                           fit: BoxFit.cover,
//                                         ),
//                                       ),
//                                     ),
//                                     Container(
//                                       height: 200,
//                                       width: 100,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(10),
//                                         image: const DecorationImage(
//                                           image: AssetImage(
//                                             "assets/images/poll.jpg",
//                                           ),
//                                           fit: BoxFit.cover,
//                                         ),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 10,
//                                 )
//                               ],
//                             ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: CustomNavBar(
//         currentIndex: _currentIndex,
//         onTap: _onNavTap,
//       ),
//     );
//   }
// }


import "dart:async";

import "package:cloud_firestore/cloud_firestore.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:mypune_app/view/Widgets/custom_nav_bar.dart";
import "package:mypune_app/view/Widgets/my_drawer.dart";
import "package:mypune_app/view/forum.dart";
import "package:mypune_app/view/services.dart";
import 'Widgets/news_topbar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyPuneApplication());
}

class MyPuneApplication extends StatelessWidget {
  const MyPuneApplication({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime loginTime = DateTime.now();

    return MaterialApp(
      title: "MyPune",
      home: HomePage(email: '', loginTime: loginTime),
    );
  }
}

class HomePage extends StatefulWidget {
  final DateTime loginTime;
  const HomePage({super.key, required String email, required this.loginTime});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late ScrollController _scrollController;
  late Timer _timer;

  late String imageToShow;

  late String greetingText;

  get loginTime => widget.loginTime;

  void _onNavTap(int index) {
    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Services()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Forum()),
      );
    }
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    greetingText = "Hello";
    imageToShow = 'assets/images/afternoon2.jpg';

    if (widget.loginTime.hour >= 5 && widget.loginTime.hour < 12) {
      imageToShow = 'assets/images/morning1.jpg';
      greetingText = "Good Morning 😊";
    } else if (widget.loginTime.hour >= 12 && widget.loginTime.hour < 16) {
      imageToShow = 'assets/images/afternoon2.jpg';
      greetingText = "Good Afternoon 😊";
    } else if (widget.loginTime.hour >= 16 && widget.loginTime.hour < 19) {
      imageToShow = 'assets/images/eve.jpg';
      greetingText = "Good Evening 😊";
    } else {
      imageToShow = 'assets/images/night1.jpg';
      greetingText = "Good Night 😊";
    }

    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double currentScroll = _scrollController.offset;
        if (currentScroll >= maxScroll) {
          _scrollController.jumpTo(0);
        } else {
          _scrollController.animateTo(
            currentScroll + MediaQuery.of(context).size.width,
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Future<String> getNAME() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists) {
        return doc['name'];
      }
    }
    return 'User  ';
  }

  int newsFeedIndex = 1;

  @override
  Widget build(BuildContext context) {
    var newsTopBarState = NewsTopBarState();
    return Scaffold(
      key: _scaffoldKey,
      drawer: Mydrawer(email: '', loginTime: loginTime),
      body: Column(
        children: [
          SizedBox(
            height: 200,
            child: Stack(children: [
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 2.7,
                      color: Colors.purple.shade300,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.3),
                      spreadRadius: 0,
                      blurRadius: 8,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Image.asset(
                  imageToShow,
                  fit: BoxFit.cover,
                  width: MediaQuery.of(context).size.width,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 25),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            _scaffoldKey.currentState?.openDrawer();
                          },
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              border: Border.all(width: 1.5, color: Colors.white),
                              shape: BoxShape.circle,
                              image: const DecorationImage(
                                image: AssetImage("assets/images/profile.jpg"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                          size: 30,
                        ),
                        const Spacer(),
                        const Icon(
                          color: Colors.white,
                          Icons.search_outlined,
                          size: 30,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        const Icon(
                          color: Colors.white,
                          Icons.circle_notifications,
                          size: 30,
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  FutureBuilder<String>(
                    future: getNAME(),
                    builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return CircularProgressIndicator(
                          color: Colors.white,
                        );
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                        return Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                greetingText,
                                style: GoogleFonts.quicksand(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                snapshot.data!,
                                style: GoogleFonts.quicksand(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ]),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 5,
                left: 8,
                right: 8,
                bottom: 10,
              ),
              child: Column(
                children: [
                  SingleChildScrollView(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          child: Image.asset(
                            "assets/images/pic1.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          child: Image.asset(
                            "assets/images/pic5.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          child: Image.asset(
                            "assets/images/pic3.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          child: Image.asset(
                            "assets/images/pic2.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          child: Image.asset(
                            "assets/images/pic4.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 180,
                          child: Image.asset(
                            "assets/images/pic6.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    children: [
                      Container(
                        height: 25,
                        width: 5,
                        color: Colors.deepPurple,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        "News Feed",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  // SingleChildScrollView(
                  //   scrollDirection: Axis.horizontal,
                  //   child: Row(
                  //     children: [
                  //       GestureDetector(
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             color: Colors.black,
                  //           ),
                  //           child: Text(
                  //             "All",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.white,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             border: Border.all(color: Colors.black, width: 1.5),
                  //             color: Colors.white,
                  //           ),
                  //           child: Text(
                  //             "PMC",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             border: Border.all(color: Colors.black, width: 1.5),
                  //             color: Colors.white,
                  //           ),
                  //           child: Text(
                  //             "Blogs",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             border: Border.all(color: Colors.black, width: 1.5),
                  //             color: Colors.white,
                  //           ),
                  //           child: Text(
                  //             "Articles",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         onTap: () {
                  //           newsFeedIndex = 4;
                  //         },
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             border: Border.all(color: Colors.black, width: 1.5),
                  //             color: Colors.white,
                  //           ),
                  //           child: Text(
                  //             "Events",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             border: Border.all(color: Colors.black, width: 1.5),
                  //             color: Colors.white,
                  //           ),
                  //           child: Text(
                  //             "Survey/Poll",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //       GestureDetector(
                  //         child: Container(
                  //           padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                  //           height: 30,
                  //           decoration: BoxDecoration(
                  //             borderRadius: BorderRadius.circular(15),
                  //             border: Border.all(color: Colors.black, width: 1.5),
                  //             color: Colors.white,
                  //           ),
                  //           child: Text(
                  //             "Competition",
                  //             style: GoogleFonts.quicksand(
                  //               color: Colors.black,
                  //               fontWeight: FontWeight.bold,
                  //             ),
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(
                  //         width: 10,
                  //       ),
                  //     ],
                  //   ),
                  // ),

                  NewsTopbar(),
                  const SizedBox(
                    height: 10,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          for (int i = 0; i < 4; i++)
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Container(
                                      height: 300,
                                      width: 150,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                            "assets/images/art.jpg",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 300,
                                      width: 150,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                            "assets/images/pmc.jpg",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
