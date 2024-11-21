import 'dart:io';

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

  void _submitMeterReading() {
    final consumerNumber = consumerNumberController.text.trim();
    if (consumerNumber.isEmpty || _selectedImage == null) {
      // ScaffoldMessenger.of(context).show(
      //    CustomSnackbar.show(){

      //   }
      //   // const SnackBar(
      //   //     content: Text("Please enter all details and attach an image.")),
      // );
      CustomSnackbar.show(
          context: context,
          message: "Please Enter Valid details and upload image");
      return;
    }
    // Submit the consumer number and image for processing
    // You can add your logic here (e.g., uploading the data to a server).
    CustomSnackbar.show(
        context: context, message: "Meter Reading Submitted Successfully!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Submit Meter Reading",
            style: GoogleFonts.montserrat(
              textStyle: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            )),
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
            ),
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Container(
                    color: Colors.blue,
                    child: ElevatedButton(
                      onPressed: _pickImageFromGallery,
                      child: Text(
                        "Upload Image from Gallery",
                        style: GoogleFonts.montserrat(
                            fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 13),
                  Container(
                    color: Colors.blue,
                    child: ElevatedButton(
                      onPressed: _captureImage,
                      child: Text(
                        "Click Image",
                        style: GoogleFonts.montserrat(
                            fontSize: 18, fontWeight: FontWeight.w600),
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
                              fontWeight: FontWeight.w500),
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
                    child: Text(
                      "No image selected.",
                      style: GoogleFonts.montserrat(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
            const Spacer(),
            SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[300],
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _submitMeterReading,
                  child: Text(
                    "Submit",
                    style: GoogleFonts.montserrat(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
