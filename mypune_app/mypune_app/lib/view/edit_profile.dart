import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mypune_app/model/user_modal.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const EditProfile());
}

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  UserModel? userModel;
  bool isLoading = true;
  String? userDocumentId;

  final ImagePicker _imagePicker = ImagePicker();
  XFile? _selectedFile;

  Future<void> uploadImage({required String fileName}) async {
    log("Add Image to firebase");

    await FirebaseStorage.instance.ref().child(fileName).putFile(
          File(_selectedFile!.path),
        );
    log("upload image");
  }

  Future<String> downloadImageURL({required String fileName}) async {
    log("GET URL TO FIREBASE");
    String url =
        await FirebaseStorage.instance.ref().child(fileName).getDownloadURL();
    log("UPLOADED URL : $url");
    return url;
  }

  void addDataToFirebase({required String url}) {
    log("upload data to cloud");

    Map<String, dynamic> data = {
      'profilePic': url,
    };
    if (userDocumentId != null) {
      FirebaseFirestore.instance
          .collection("users")
          .doc(userDocumentId)
          .set(data, SetOptions(merge: true));
    } else {
      log("User document ID is null,cannot add data");
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser?.uid)
          .get();

      if (userDoc.exists) {
        final data = userDoc.data();

        if (data is Map<String, dynamic>) {
          setState(() {
            userModel = UserModel.fromMap({
              'id': userDoc.id,
              'name': data['name'] ?? '',
              'email': data['email'] ?? '',
              'mobile': data['mobile'] ?? '',
              'dateOfBirth': data['dateOfBirth'] ?? '',
              'gender': data['gender'] ?? '',
              'profilePic': data['profilePic'] ?? '',
            });
            userDocumentId = userDoc.id;
            isLoading = false;
          });
        } else {
          throw Exception("Unexpected data type: ${data.runtimeType}");
        }
      } else {
        setState(() {
          isLoading = false;
        });

        log("User document does not exist.");
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      log("Error fetching user data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Profile",
            style: GoogleFonts.quicksand(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          centerTitle: true,
        ),
        body: isLoading
            ? Center(child: CircularProgressIndicator())
            : userModel == null
                ? Center(
                    child: Text("failed to load profile"),
                  )
                : SingleChildScrollView(
                    child: Column(children: [
                    const SizedBox(height: 20),
                    Center(
                      child: GestureDetector(
                        onTap: () async {
                          _selectedFile = await _imagePicker.pickImage(
                              source: ImageSource.gallery);
                          if (_selectedFile != null) {
                            log("File = ${_selectedFile!.path}");
                            setState(() {});
                          }
                        },
                        // child: CircleAvatar(
                        //   radius: 60,
                        //   child: (_selectedFile == null)
                        //       ? Image.asset("assets/images/profile.jpg")
                        //       : Image.file(
                        //           File(_selectedFile!.path),
                        //           fit: BoxFit.cover,
                        //         ),
                        // ),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundImage: (_selectedFile != null)
                              ? FileImage(File(_selectedFile!.path))
                              : (userModel?.profilePic != null &&
                                          userModel!.profilePic!.isNotEmpty
                                      ? NetworkImage(userModel!.profilePic!)
                                      : AssetImage("assets/images/profile.jpg"))
                                  as ImageProvider,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () async {
                        if (_selectedFile != null) {
                          String fileName =
                              _selectedFile!.name + DateTime.now().toString();
                          await uploadImage(fileName: fileName);
                          String url =
                              await downloadImageURL(fileName: fileName);
                          addDataToFirebase(url: url);
                          // await getDataFromFirebase();
                          setState(() {
                            userModel = userModel?.copyWith(profilePic: url);
                          });
                        } else {
                          log("No Image Selected");
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Text(
                          "Add Pic",
                          style: GoogleFonts.quicksand(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      userModel!.name,
                      style: GoogleFonts.quicksand(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 25, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Text(
                              "Personal Details",
                              style: GoogleFonts.quicksand(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 25, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Text(
                              "Edit",
                              style: GoogleFonts.quicksand(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "PERSONAL DETAILS",
                            style: GoogleFonts.quicksand(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _buildDetailRow("Full Name", userModel!.name),
                          const SizedBox(height: 10),
                          _buildDetailRow("Birth Date", userModel!.dateOfBirth),
                          const SizedBox(height: 10),
                          _buildDetailRow("Mobile Number", userModel!.mobile),
                          const SizedBox(height: 10),
                          _buildDetailRow("Email ID", userModel!.email),
                          const SizedBox(height: 10),
                          _buildDetailRow("Address", "Katraj"),
                          const SizedBox(height: 30),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "NOTIFICATIONS",
                                  style: GoogleFonts.quicksand(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                _buildNotificationOption("Email ID", true),
                                const SizedBox(height: 10),
                                _buildNotificationOption("SMS", true),
                                const SizedBox(height: 10),
                                _buildNotificationOption(
                                    "Push Notification", true),
                              ],
                            ),
                          ),
                          const SizedBox(height: 30),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "CHANGE PASSWORD",
                                  style: GoogleFonts.quicksand(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                _buildPasswordField("Old Password"),
                                const SizedBox(height: 15),
                                _buildPasswordField("New Password"),
                                const SizedBox(height: 15),
                                _buildPasswordField("Confirm Password"),
                                const SizedBox(height: 20),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.lightBlue,
                                    minimumSize: const Size.fromHeight(50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: () {},
                                  child: Text(
                                    "CHANGE PASSWORD",
                                    style: GoogleFonts.quicksand(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Center(
                                  child: TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      "Delete Account",
                                      style: GoogleFonts.quicksand(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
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
                  ])));
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.quicksand(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: GoogleFonts.quicksand(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(String label) {
    return TextField(
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.quicksand(
          fontSize: 16,
          color: Colors.grey[600],
        ),
        suffixIcon: Icon(Icons.visibility_off, color: Colors.grey[600]),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.lightBlue),
        ),
      ),
    );
  }

  Widget _buildNotificationOption(String title, bool isEnabled) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.quicksand(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        Switch(
          value: isEnabled,
          onChanged: (value) {},
          activeColor: Colors.teal,
        ),
      ],
    );
  }
}
