import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypune_app/controller/shared_preference.dart';

import 'package:mypune_app/view/editadminprofile.dart';
import 'package:mypune_app/view/first_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const EmployeeDrawer());
}

class EmployeeDrawer extends StatelessWidget {
  const EmployeeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime loginTime = DateTime.now();
    return MaterialApp(
      title: "MyPune",
      home: Employeedrawer(email: '', loginTime: loginTime),
    );
  }
}

class Employeedrawer extends StatefulWidget {
  final DateTime loginTime;
  const Employeedrawer({super.key, required String email, required this.loginTime});

  @override
  State<Employeedrawer> createState() => _EmployeedrawerState();
}

class _EmployeedrawerState extends State<Employeedrawer> {
  String userName = 'User ';
  String userMobile = 'Not Available';
  String employeeid = 'No Id';

  @override
  void initState() {
    super.initState();
    _fetchEmployeeDetails();
  }

 Future<void> _fetchEmployeeDetails() async {
  
    Map<String, String> details = await getEmployeeDetail();
    setState(() {
      userName = details['name'] ?? 'User ';
      userMobile = details['mobile'] ?? 'Not Available';
      employeeid = details['employeeId'] ?? 'Not Available';
    });
  }

  Future<Map<String, String>> getEmployeeDetail() async {
    //String? source = await SessionData.getSource();
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('employee')
          .doc(user.uid)
          .get();
      if (doc.exists) {
        return {
          'name': doc['name'],
          'mobile': doc['mobile'],
          'employeeId': doc['employeeId'],
        };
      }
    }
    return {'name': 'User ', 'mobile': 'Not Available', 'employeeId': "No Id"};
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.7,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 230,
              width: MediaQuery.of(context).size.width * 0.7,
              child: DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.white60,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 75,
                      width: 75,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage("assets/images/profile.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Column(
                          children: [
                            Text(
                              userName,
                              style: GoogleFonts.quicksand(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              "+91 $userMobile",
                              style: GoogleFonts.quicksand(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade900,
                              ),
                            ),
                            Text(
                              employeeid,
                              style: GoogleFonts.quicksand(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const EditAdminProfile()),
                            );
                          },
                          child: Icon(
                            Icons.chevron_right_sharp,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  _buildDrawerItem(
                    context,
                    icon: Icons.article,
                    title: "My Blogs",
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    context,
                    icon: Icons.call,
                    title: "Contact Us",
                    onTap: () {},
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.info_outline,
                    title: "About Us",
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    context,
                    icon: Icons.document_scanner,
                    title: "Terms And Conditions",
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    context,
                    icon: Icons.logout,
                    title: "Logout",
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Confirm Logout"),
                            content:
                                const Text("Are you sure you want to log out?"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text("No"),
                              ),
                              TextButton(
                                onPressed: () async {
                                  await SessionData.clearSessionData();
                                  // ignore: use_build_context_synchronously
                                  Navigator.of(context).pop();
                                  Navigator.pushAndRemoveUntil(
                                    // ignore: use_build_context_synchronously
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => MyPune()),
                                    (Route<dynamic> route) => false,
                                  );
                                },
                                child: const Text("Yes"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context,
      {required IconData icon,
      required String title,
      required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(
        icon,
        size: 24,
        color: Colors.blueAccent.shade700,
      ),
      title: Text(
        title,
        style: GoogleFonts.quicksand(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.black,
      thickness: 1.1,
      indent: 16,
      endIndent: 16,
    );
  }
}
