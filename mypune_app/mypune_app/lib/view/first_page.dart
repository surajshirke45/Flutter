import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypune_app/controller/shared_preference.dart';
import 'package:mypune_app/view/login_page.dart';
import 'package:mypune_app/view/signup_page.dart';

class MyPune extends StatefulWidget {
  const MyPune({super.key});

  @override
  State<MyPune> createState() => _MyPuneState();
}

class _MyPuneState extends State<MyPune> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.lightBlue[100]!, Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 49,
                ),
                Container(
                  padding: const EdgeInsets.all(35),
                  child: Text(
                    "Experience Pune Like Never Before!",
                    style: GoogleFonts.quicksand(
                        color: const Color.fromARGB(255, 5, 61, 157),
                        fontSize: 35,
                        fontWeight: FontWeight.w900,
                        wordSpacing: -3.5,
                        letterSpacing: 0.5),
                  ),
                ),
                Image.asset("assets/images/family2.png"),
                const SizedBox(
                  height: 10,
                ),
                GestureDetector(
                  onTap: () async{
                    await SessionData.storeSource('citizen');
                    Navigator.push(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginScreen()),
                    );
                  },
                  child: Container(
                      alignment: Alignment.center,
                      height: 50,
                      width: 350,
                      decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 67, 119, 210),
                          borderRadius: BorderRadius.all(Radius.circular(25))),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          "Citizen Login",
                          style: GoogleFonts.quicksand(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5),
                        ),
                      )),
                ),
                const SizedBox(
                  height: 13,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SignUpScreen()),
                    );
                  },
                  child: Container(
                      alignment: Alignment.center,
                      height: 50,
                      width: 350,
                      decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 67, 119, 210),
                          borderRadius: BorderRadius.all(Radius.circular(25))),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          "Citizen Registration",
                          style: GoogleFonts.quicksand(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5),
                        ),
                      )),
                ),
                const SizedBox(
                  height: 13,
                ),
                GestureDetector(
                   onTap: () async{
                    await SessionData.storeSource('employee');
                    Navigator.push(
                      // ignore: use_build_context_synchronously
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginScreen()),
                    );
                  },
                  child: Container(
                      alignment: Alignment.center,
                      height: 50,
                      width: 350,
                      decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 67, 119, 210),
                          borderRadius: BorderRadius.all(Radius.circular(25))),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          "Employee Login",
                          style: GoogleFonts.quicksand(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5),
                        ),
                      )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
