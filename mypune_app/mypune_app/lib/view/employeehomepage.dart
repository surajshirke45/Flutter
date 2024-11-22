import "dart:async";

import "package:cloud_firestore/cloud_firestore.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:mypune_app/view/Widgets/custom_nav_bar.dart";
import "package:mypune_app/view/Widgets/employee_drawer.dart";
import "package:mypune_app/view/forum.dart";
import "package:mypune_app/view/manageservices.dart";


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyPuneApplication1());
}

class MyPuneApplication1 extends StatelessWidget {
  const MyPuneApplication1({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime loginTime = DateTime.now();

    return MaterialApp(
      title: "MyPune",
      home: EmployeeHomePage(email: '', loginTime: loginTime),
    );
  }
}

class EmployeeHomePage extends StatefulWidget {
  final DateTime loginTime;
  const EmployeeHomePage(
      {super.key, required String email, required this.loginTime});

  @override
  State<EmployeeHomePage> createState() => _EmployeeHomePageState();
}

class _EmployeeHomePageState extends State<EmployeeHomePage> {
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
        MaterialPageRoute(builder: (context) => const ManageService()),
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
    // _scrollController = ScrollController();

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
  }

  @override
  void dispose() {
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Future<Map<String, String>> getNAME() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('employee')
          .doc(user.uid)
          .get();
      if (doc.exists) {
        return {'name': doc['name'], 'employeeId': doc['employeeId']};
      }
    }
    return {'name': 'User', 'employeeId': 'Invalid Id'};
  }

  Future<List<Map<String, dynamic>>> fetchUsers() async {
    QuerySnapshot alluser =
        await FirebaseFirestore.instance.collection('users').get();

    return alluser.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Employeedrawer(email: '', loginTime: loginTime),
      body: Column(children: [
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 25),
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
                FutureBuilder<Map<String, String>>(
                  future: getNAME(),
                  builder: (BuildContext context,
                      AsyncSnapshot<Map<String, String>> snapshot) {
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
                              snapshot.data!['name'] ?? 'User',
                              style: GoogleFonts.quicksand(
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'ID : ${snapshot.data!['employeeId'] ?? 'Unknown'}', // Access employeeId from the map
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
        Padding(
          padding: const EdgeInsets.only(
            top: 2,
            left: 8,
            right: 8,
            bottom: 2,
          ),
          child: Column(
            children: [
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
                    "Citizens List",
                    style: GoogleFonts.quicksand(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: fetchUsers(),
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text("No users Found"),
                );
              } else {
                final users = snapshot.data!;
                return ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return Card(
                      surfaceTintColor: Colors.grey[900],
                      shadowColor: Colors.grey[500],
                      margin: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      elevation: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ID: ${user['id']}',
                                style: GoogleFonts.quicksand(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Name: ${user['name']}',
                                style: GoogleFonts.quicksand(fontSize: 16),
                              ),
                              Text(
                                'Email: ${user['email']}',
                                style: GoogleFonts.quicksand(fontSize: 16),
                              ),
                              Text(
                                'Mobile: ${user['mobile']}',
                                style: GoogleFonts.quicksand(fontSize: 16),
                              ),
                              Text(
                                'DOB: ${user['dateOfBirth']}',
                                style: GoogleFonts.quicksand(fontSize: 16),
                              ),
                              Text(
                                'Gender: ${user['gender']}',
                                style: GoogleFonts.quicksand(fontSize: 16),
                              ),
                            ]),
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ]),
      bottomNavigationBar: CustomNavBar(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
