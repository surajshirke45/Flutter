import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypune_app/view/Widgets/meter_reading.dart';
import 'package:mypune_app/view/electricity.dart';

class Mscb extends StatefulWidget {
  const Mscb({super.key});

  @override
  State<Mscb> createState() => _MscbState();
}

class _MscbState extends State<Mscb> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "MAHAVITRAN PUNE",
          style: GoogleFonts.montserrat(
            textStyle: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_sharp, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "MSEB Services at your fingertips!",
                style: GoogleFonts.montserrat(
                  textStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Divider(
                thickness: 3,
                indent: 10,
                endIndent: 10,
                color: Colors.black,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 15,
                children: [
                  _buildServiceCard(
                    imagePath: "assets/images/payment.png",
                    title: "View/Pay Bill Online",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Electricity()),
                      );
                    },
                  ),
                  _buildServiceCard(
                    imagePath: "assets/images/meter-checker.png",
                    title: "Submit Meter Reading",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SubmitMeterReading()),
                      );
                    },
                  ),
                  _buildServiceCard(
                    imagePath: "assets/images/helpline.png",
                    title: "Contact MSEB Helplines",
                    onTap: () {
                      // Add functionality here
                    },
                  ),
                  _buildServiceCard(
                    imagePath: "assets/images/thief.png",
                    title: "Report Power Theft",
                    onTap: () {
                      // Add functionality here
                    },
                  ),
                  _buildServiceCard(
                    imagePath: "assets/images/save-energy.png",
                    title: "Mahavitran Abhay Yojna 2024",
                    onTap: () {
                      // Add functionality here
                    },
                  ),
                  _buildServiceCard(
                    imagePath: "assets/images/transformer.png",
                    title: "Report Transformer Failure",
                    onTap: () {
                      // Add functionality here
                    },
                  ),
                  _buildServiceCard(
                    imagePath: "assets/images/feedback.png",
                    title: "Provide Feedback",
                    onTap: () {
                      // Add functionality here
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper Function to Build Service Cards
  Widget _buildServiceCard({
    required String imagePath,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.blue,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath,
              height: 65,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error, size: 65, color: Colors.red);
              },
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
