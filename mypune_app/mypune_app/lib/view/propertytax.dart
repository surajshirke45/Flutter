import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

//import 'package:pune_guide/view/services.dart';

class PropertyTax extends StatefulWidget {
  const PropertyTax({super.key});

  @override
  State<PropertyTax> createState() => _PropertyTaxState();
}

class _PropertyTaxState extends State<PropertyTax> {
  TextEditingController sectionIdController = TextEditingController();
  TextEditingController pethIdController = TextEditingController();
  TextEditingController accountNoController = TextEditingController();
  TextEditingController paymentAmountController = TextEditingController();
  TextEditingController applicantMobileController = TextEditingController();
  TextEditingController applicantEmailController = TextEditingController();

  String? selectedPropertyType;
  String? selectedPaymentMethod;

  final List<String> propertyTypeOptions = [
    "Residential",
    "Commercial",
    "Industrial",
    "Agricultural",
  ];

  final List<String> paymentOptions = [
    "Credit Card",
    "Debit Card",
    "Net Banking",
    "UPI",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pay Property Tax",
            style: GoogleFonts.montserrat(
                textStyle: const TextStyle(
              color: Color.fromARGB(255, 255, 255, 255),
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: BorderSide.strokeAlignCenter,
            ))),
        leading: GestureDetector(
          child: IconButton(
            icon: const Icon(
              Icons.arrow_back_sharp,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue[100]!, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
            const SizedBox(height: 20),

            // Property Type Dropdown
            Text("Property Type:",
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            DropdownButton<String>(
              isExpanded: true,
              hint: const Text("Select Property Type"),
              value: selectedPropertyType,
              onChanged: (String? newValue) {
                setState(() {
                  selectedPropertyType = newValue;
                });
              },
              items: propertyTypeOptions
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),

            // Section ID Input
            Text("Section ID:",
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
              controller: sectionIdController,
              decoration: InputDecoration(
                hintText: "Enter Section ID",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blueAccent),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Peth ID Input
            Text("Peth ID:",
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
              controller: pethIdController,
              decoration: InputDecoration(
                hintText: "Enter Peth ID",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blueAccent),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Account No Input
            Text("Account No:",
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
                controller: accountNoController,
                decoration: const InputDecoration(
                  hintText: "Enter Account No",
                  filled: true,
                )),
            const SizedBox(height: 14),
            // Property Dues Details Section
            Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.lightBlue[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(children: [
                  Text("Property Dues Details",
                      style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: paymentAmountController,
                    decoration: InputDecoration(
                      hintText: "I want to Pay",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: applicantMobileController,
                    decoration: InputDecoration(
                      hintText: "Applicant Mobile No",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: applicantEmailController,
                    decoration: InputDecoration(
                      hintText: "Applicant Email Id",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Payment Gateway Selection
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: paymentOptions.map((String option) {
                        return Row(
                          children: [
                            Radio<String>(
                              value: option,
                              groupValue: selectedPaymentMethod,
                              onChanged: (String? value) {
                                setState(() {
                                  selectedPaymentMethod = value;
                                });
                              },
                            ),
                            Text(option,
                                style: GoogleFonts.montserrat(fontSize: 14)),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20)
                ]))
          ]),
        ),
      ),
    );
  }
}


