import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mypune_app/model/employee_modal.dart';

import 'package:mypune_app/view/login_page.dart';
import 'package:mypune_app/view/snackbar.dart';

class EmployeeSignUpScreen extends StatefulWidget {
  const EmployeeSignUpScreen({super.key});

  @override
  State<EmployeeSignUpScreen> createState() => _EmployeeSignUpScreenState();
}

class _EmployeeSignUpScreenState extends State<EmployeeSignUpScreen> {
  TextEditingController nameTextEditingController = TextEditingController();
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();
  TextEditingController dateofBirthTextEditingController =
      TextEditingController();
  TextEditingController genderTextEditingController = TextEditingController();
  TextEditingController mobileTextEditingController = TextEditingController();
  TextEditingController employeeIdTextEditingController =
      TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    final List<String> genderOptions = ['Male', 'Female', 'Other'];

    void showGenderSelectionDialog() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Select your gender'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: genderOptions.map((gender) {
                return ListTile(
                  title: Text(gender),
                  onTap: () {
                    setState(() {
                      genderTextEditingController.text = gender;
                    });
                    Navigator.of(context).pop();
                  },
                );
              }).toList(),
            ),
          );
        },
      );
    }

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
            padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
            child: Column(
              children: [
                Text(
                  " Employee SignUp",
                  style: GoogleFonts.quicksand(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Name",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextField(
                        controller: nameTextEditingController,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "E-mail",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextField(
                        controller: emailTextEditingController,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Mobile Number",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextField(
                        controller: mobileTextEditingController,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Employee ID",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextField(
                        controller: employeeIdTextEditingController,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        "Password",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextField(
                        controller: passwordTextEditingController,
                        obscureText: _showPassword,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                        decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 10),
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black),
                            ),
                            suffixIcon: Icon(
                              (_showPassword)
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white,
                            )),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "DOB",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      TextField(
                        controller: dateofBirthTextEditingController,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          suffixIcon: Icon(Icons.calendar_month_outlined),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                        ),
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            firstDate: DateTime(1950),
                            lastDate: DateTime(2025),
                          );
                          String formattedDate =
                              DateFormat.yMMMd().format(pickedDate!);
                          setState(() {
                            dateofBirthTextEditingController.text =
                                formattedDate;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Gender",
                        style: GoogleFonts.quicksand(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        child: TextField(
                          controller: genderTextEditingController,
                          onTap: () {
                            showGenderSelectionDialog();
                            setState(() {});
                          },
                          style: const TextStyle(
                              fontSize: 18, color: Colors.black),
                          decoration: const InputDecoration(
                            contentPadding: EdgeInsets.symmetric(vertical: 10),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const LoginScreen()),
                          );
                        },
                        child: Center(
                          child: GestureDetector(
                            onTap: () async {
                              if (nameTextEditingController.text
                                      .trim()
                                      .isNotEmpty &&
                                  emailTextEditingController.text
                                      .trim()
                                      .isNotEmpty &&
                                  employeeIdTextEditingController.text
                                      .trim()
                                      .isNotEmpty &&
                                  passwordTextEditingController.text
                                      .trim()
                                      .isNotEmpty &&
                                  dateofBirthTextEditingController.text
                                      .trim()
                                      .isNotEmpty &&
                                  genderTextEditingController.text
                                      .trim()
                                      .isNotEmpty) {
                                try {
                                  UserCredential employeeCredential =
                                      await _firebaseAuth
                                          .createUserWithEmailAndPassword(
                                              email: emailTextEditingController
                                                  .text
                                                  .trim(),
                                              password:
                                                  passwordTextEditingController
                                                      .text
                                                      .trim());

                                  String employeeId =
                                      employeeCredential.user!.uid;

                                  EmployeeModel employeeModel = EmployeeModel(
                                    id: employeeId,
                                    name: nameTextEditingController.text.trim(),
                                    email:
                                        emailTextEditingController.text.trim(),
                                    employeeId: employeeIdTextEditingController
                                        .text
                                        .trim(),
                                    mobile:
                                        mobileTextEditingController.text.trim(),
                                    dateOfBirth:
                                        dateofBirthTextEditingController.text
                                            .trim(),
                                    gender:
                                        genderTextEditingController.text.trim(),
                                  );

                                  await FirebaseFirestore.instance
                                      .collection('employee')
                                      .doc(employeeId)
                                      .set(employeeModel.toMap());

                                  log("Employee Credentials : $employeeCredential");
                                  // ignore: use_build_context_synchronously
                                  CustomSnackbar.show(
                                    message: "Employee Register Successfully",
                                    // ignore: use_build_context_synchronously
                                    context: context,
                                  );
                                  if (!context.mounted) return;
                                  Navigator.of(context).pop();
                                } on FirebaseAuthException catch (error) {
                                  log(error.code);
                                  log("${error.message}");

                                  CustomSnackbar.show(
                                    message: error.message!,
                                    context: context,
                                  );
                                }
                                //clearTextEditingController();
                              } else {
                                CustomSnackbar.show(
                                  message: "Please Enter Valid Information",
                                  context: context,
                                );
                              }
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 58,
                              width: 300,
                              decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                color: Colors.pink,
                              ),
                              child: Text(
                                "Submit",
                                style: GoogleFonts.quicksand(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
