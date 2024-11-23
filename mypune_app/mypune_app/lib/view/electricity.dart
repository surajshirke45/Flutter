

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypune_app/view/snackbar.dart';

class Electricity extends StatefulWidget {
  const Electricity({super.key});

  @override
  State<Electricity> createState() => _ElectricityState();
}

class _ElectricityState extends State<Electricity> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController consumerNumberController =
      TextEditingController();
  String? selectedBillingUnit;

  final List<String> billingUnitOptions = [
    "4853 : PUNE(R) CIRCLE",
    "4860 : NANDED CITY",
    "0817 : HADAPSAR",
    "0841 : BHOR",
    "4745 : HADAPSAR",
    "4681 : SAHAKARNAGAR",
    "4597 : SHIVAJINAGAR",
    "3069 : KOTHRUD",
    "3081 : KATRAJ",
    "3042 : PADMAVATI",
    "0251 : BIBVEWADI",
    "3082 : SWARGATE",
    "4282 : NANAPETH",
    "3444 : CAMP",
    "4323 : MANGDEWADI",
    "4995 : URULI",
    "4992 : UNDRI-PISOLI",
    "0078 : KASBAPETH",
    "3491 : ABC CHOWK",
    "0250 : TALJAI",
    "2933 : BHARTIVIHAR",
    "0371 : GOKULNAGAR",
    "3111 : NARHE",
  ];

  void submitForm() {
    if (nameController.text.isEmpty ||
        consumerNumberController.text.isEmpty ||
        selectedBillingUnit == null) {
      CustomSnackbar.show(
          context: context, message: "Please Enter Valid Details");
      return;
    }

    // Process the form submission
    CustomSnackbar.show(context: context, message: "Submitted SuccessFully");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Pay Your Bill",
          style:
              GoogleFonts.montserrat(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("Enter Your Name:"),
            _buildTextField(nameController, "Enter your name"),
            const SizedBox(height: 14),
            _buildLabel("Enter Your Consumer Number:"),
            _buildTextField(
                consumerNumberController, "Enter your consumer number"),
            const SizedBox(height: 14),
            _buildLabel("Select Your Billing Unit (BU):"),
            _buildDropdown(),
            const SizedBox(
              height: 20,
              //width: 300,
            ),
            Center(
              child: ElevatedButton(
                onPressed: submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[300],
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Submit",
                    style: GoogleFonts.montserrat(
                        fontSize: 18, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 30),
            _buildInstructions(),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.montserrat(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint) {
    return TextField(
      keyboardType: TextInputType.phone,
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedBillingUnit,
      hint: const Text("Select Billing Unit"),
      items: billingUnitOptions.map((unit) {
        return DropdownMenuItem<String>(
          value: unit,
          child: Text(unit),
        );
      }).toList(),
      onChanged: (value) => setState(() => selectedBillingUnit = value),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildInstructions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: "Instructions"),
        const SizedBox(height: 8),
        const Text(
          "1. Select a payment gateway for your electricity bill.\n"
          "2. Supported methods include UPI, EMI, IMPS, Debit/Credit Cards.\n"
          "3. For issues, email mseb@punecorporation.org.\n"
          "4. Wait up to 3 working days for transaction updates.",
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
          fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
    );
  }
}
