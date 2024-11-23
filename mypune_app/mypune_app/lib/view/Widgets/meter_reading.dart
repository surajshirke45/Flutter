import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mypune_app/view/snackbar.dart';

class SubmitMeterReading extends StatefulWidget {
  const SubmitMeterReading({super.key});

  @override
  State<SubmitMeterReading> createState() => _SubmitMeterReadingState();
}

class _SubmitMeterReadingState extends State<SubmitMeterReading> {
  final TextEditingController consumerNumberController =
      TextEditingController();
  File? _selectedImage;

  Future<void> _pickImageFromGallery() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _captureImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  void _submitMeterReading() async {
    final consumerNumber = consumerNumberController.text.trim();

    
    if (consumerNumber.isEmpty || _selectedImage == null) {
      CustomSnackbar.show(
        context: context,
        message: "Please enter valid details and upload an image.",
      );
      return;
    }
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        CustomSnackbar.show(context: context, message: "Invalid");
        return;
      }
      String fileName =
          'meter_readings/$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      final uploadTask =
          await FirebaseStorage.instance.ref(fileName).putFile(_selectedImage!);
      final imageUrl = await uploadTask.ref.getDownloadURL();

      final servicesDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('services')
          .doc();

      await servicesDoc.set({
        'consumerNumber': consumerNumber,
        'imageUrl': imageUrl,
       // 'timestamp': FieldValue.serverTimestamp(),
      });

      CustomSnackbar.show(
        // ignore: use_build_context_synchronously
        context: context,
        message: "Meter Reading Submitted Successfully!",
        duration: const Duration(seconds: 1),
      );
      setState(() {
        consumerNumberController.clear();
        _selectedImage = null;
      });
    } catch (e) {
      // ignore: use_build_context_synchronously
      CustomSnackbar.show(context: context, message: "Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Submit Meter Reading",
          style: GoogleFonts.montserrat(
            textStyle: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Enter Your Consumer Number:",
              style: GoogleFonts.montserrat(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 13),
            TextField(
              controller: consumerNumberController,
              decoration: const InputDecoration(
                hintText: "Consumer Number",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  ElevatedButton(
                    style: ButtonStyle(
                      overlayColor: WidgetStateProperty.all(Colors.grey[300]),
                      backgroundColor: WidgetStateProperty.all(Colors.blue),
                    ),
                    onPressed: _pickImageFromGallery,
                    child: Text(
                      "Upload Image from Gallery",
                      style: GoogleFonts.montserrat(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 13),
                  ElevatedButton(
                    style: ButtonStyle(
                      overlayColor: WidgetStateProperty.all(Colors.grey[300]),
                      backgroundColor: WidgetStateProperty.all(Colors.blue),
                    ),
                    onPressed: _captureImage,
                    child: Text(
                      "Click Image",
                      style: GoogleFonts.montserrat(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _selectedImage != null
                ? Center(
                    child: Column(
                      children: [
                        Text(
                          "Selected Image:",
                          style: GoogleFonts.montserrat(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 13),
                        Image.file(
                          _selectedImage!,
                          height: 200,
                        ),
                      ],
                    ),
                  )
                : Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.image,
                          size: 100,
                          color: Colors.grey[300],
                        ),
                        Text(
                          "No image selected.",
                          style: GoogleFonts.montserrat(
                            fontSize: 16,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[300],
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _submitMeterReading,
                child: Text(
                  "Submit",
                  style: GoogleFonts.montserrat(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
