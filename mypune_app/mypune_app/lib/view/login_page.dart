import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypune_app/controller/shared_preference.dart';
import 'package:mypune_app/view/employee_signup.dart';
import 'package:mypune_app/view/employeehomepage.dart';
import 'package:mypune_app/view/home.dart';
import 'package:mypune_app/view/signup_page.dart';
import 'package:mypune_app/view/snackbar.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State createState() => _LoginScreenState();
}

class _LoginScreenState extends State {
  final TextEditingController emailTextEditingController =
      TextEditingController();
  final TextEditingController passwordTextEditingController =
      TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool _showPassword = false;
  void _resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);

      CustomSnackbar.show(
        message: "Check Email For Reset Password",

        // ignore: use_build_context_synchronously
        context: context,
      );
    } on FirebaseAuthException catch (error) {
      CustomSnackbar.show(
          // ignore: use_build_context_synchronously
          message: error.message!,
          // ignore: use_build_context_synchronously
          context: context);
    }
  }

  void _showResetPasswordDialog() {
    TextEditingController resetEmailController = TextEditingController();
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text("Reset Your Password"),
            content: TextField(
              controller: resetEmailController,
              decoration: const InputDecoration(hintText: "Enter Your Email"),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  _resetPassword(resetEmailController.text.trim());
                  Navigator.of(context).pop();
                },
                child: const Text("Send"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("Cancel"),
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue[100]!, Colors.lightBlue[50]!],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(
              top: 50,
              left: 10,
              right: 10,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "Login",
                    style: GoogleFonts.quicksand(
                      fontSize: 50,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: emailTextEditingController,
                        style: const TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "Enter your email",
                          hintStyle: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextField(
                        controller: passwordTextEditingController,
                        style: const TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                        ),
                        obscureText: _showPassword,
                        decoration: InputDecoration(
                            hintText: "Enter your password",
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                              ),
                            ),
                            hintStyle: GoogleFonts.quicksand(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black,
                              ),
                            ),
                            suffixIcon: GestureDetector(
                              onTap: () {
                                _showPassword = !_showPassword;

                                setState(() {});
                              },
                              child: Icon(
                                (_showPassword)
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.black,
                              ),
                            )),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      GestureDetector(
                        onTap: _showResetPasswordDialog,
                        child: Text(
                          "Forget your password?",
                          style: GoogleFonts.quicksand(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: const Color.fromARGB(255, 10, 79, 136),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        onTap: () async {
                          String? source = await SessionData.getSource();
                          if (source == 'citizen') {
                            if (emailTextEditingController.text
                                    .trim()
                                    .isNotEmpty &&
                                passwordTextEditingController.text
                                    .trim()
                                    .isNotEmpty) {
                              try {
                                UserCredential userCredential =
                                    await _firebaseAuth
                                        .signInWithEmailAndPassword(
                                  email: emailTextEditingController.text,
                                  password: passwordTextEditingController.text,
                                );
                                log("User : UserCredentials:${userCredential.user!.email}");
                                DateTime loginTime = DateTime.now();
                                if (!context.mounted) return;
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return HomePage(
                                          email: userCredential.user!.email!,
                                          loginTime: loginTime);
                                    },
                                  ),
                                );
                              } on FirebaseAuthException catch (error) {
                                log("User : ERROR :${error.code}");
                                log("User : ERROR :${error.message}");
                                CustomSnackbar.show(
                                  message: error.code,
                                  // ignore: use_build_context_synchronously
                                  context: context,
                                );
                              }
                            }
                          }else if(source == 'employee'){ 
                            if (emailTextEditingController.text
                                    .trim()
                                    .isNotEmpty &&
                                passwordTextEditingController.text
                                    .trim()
                                    .isNotEmpty) {
                              try {
                                UserCredential employeeCredential =
                                    await _firebaseAuth
                                        .signInWithEmailAndPassword(
                                  email: emailTextEditingController.text,
                                  password: passwordTextEditingController.text,
                                );
                                log("User : UserCredentials:${employeeCredential.user!.email}");
                                DateTime loginTime = DateTime.now();
                                if (!context.mounted) return;
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return EmployeeHomePage(
                                          email: employeeCredential.user!.email!,
                                          loginTime: loginTime);
                                    },
                                  ),
                                );
                              } on FirebaseAuthException catch (error) {
                                log("User : ERROR :${error.code}");
                                log("User : ERROR :${error.message}");
                                CustomSnackbar.show(
                                  message: error.code,
                                  // ignore: use_build_context_synchronously
                                  context: context,
                                );
                              }
                            }

                          }
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 58,
                          width: 400,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: Colors.pink,
                          ),
                          child: Text(
                            "Continue",
                            style: GoogleFonts.quicksand(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Center(
                        child: Text(
                          "Do not have account?",
                          style: GoogleFonts.quicksand(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          String? source = await SessionData.getSource();
                          if (source == 'citizen') {
                            Navigator.push(
                              // ignore: use_build_context_synchronously
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SignUpScreen()),
                            );
                          } else if (source == 'employee') {
                            Navigator.push(
                              // ignore: use_build_context_synchronously
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const EmployeeSignUpScreen()),
                            );
                          }
                        },
                        child: Center(
                          child: Text(
                            "Signup",
                            style: GoogleFonts.quicksand(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Text(
                            "or",
                            style: GoogleFonts.quicksand(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(
                            width: 12,
                          ),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Container(
                        alignment: Alignment.center,
                        height: 50,
                        width: 400,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromARGB(255, 129, 126, 126)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/facebook.jpg",
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                "Continue with Facebook",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        alignment: Alignment.center,
                        height: 50,
                        width: 400,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromARGB(255, 129, 126, 126)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/google-logo.png",
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                "Continue with Google",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        alignment: Alignment.center,
                        height: 50,
                        width: 400,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromARGB(255, 129, 126, 126)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/apple.png",
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                "Continue with Apple",
                                style: GoogleFonts.quicksand(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
