import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mypune_app/view/snackbar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const UserDetailsPage(
    userId: '',
    user: {},
  ));
}

class UserDetailsPage extends StatefulWidget {
  final String userId;

  const UserDetailsPage(
      {super.key, required this.userId, required Map<String, dynamic> user});

  @override
  State<UserDetailsPage> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<UserDetailsPage> {
  TextEditingController billAmountcontroller = TextEditingController();

  void submitForm() async {
    final billAmount = billAmountcontroller.text.trim();
    if (billAmount.isEmpty) {
      CustomSnackbar.show(
          context: context, message: "Please Enter Valid Details");
      return;
    }
    try{
      final servicesCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userId)
        .collection('services');

         await servicesCollection.add({
      'billAmount': billAmount,
     // 'timestamp': timestamp,
    });
        CustomSnackbar.show(
        // ignore: use_build_context_synchronously
        context: context, message: "Bill amount sent successfully!");
        billAmountcontroller.clear();
         } catch (e) {
    // Error feedback
    CustomSnackbar.show(
        // ignore: use_build_context_synchronously
        context: context, message: "Failed to send bill amount: $e");
  }
    }
    

   

  Future<Map<String, dynamic>> fetchUserDetails() async {
    DocumentSnapshot doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userId)
        .get();

    if (doc.exists) {
      return doc.data() as Map<String, dynamic>;
    }
    return {};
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "User Details",
          style: GoogleFonts.quicksand(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: fetchUserDetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text("Error: ${snapshot.error}"),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("User data not found."),
            );
          }

          final user = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Center(
                  child: CircleAvatar(
                    radius: 80,
                    backgroundImage: user['profilePic'] != null
                        ? NetworkImage(user['profilePic'])
                        : const AssetImage('assets/images/profile.jpg')
                            as ImageProvider,
                    backgroundColor: Colors.grey[200],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.purple.shade50,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Name: ${user['name'] ?? 'N/A'}",
                            style: GoogleFonts.quicksand(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600)),
                        Text("ID: ${user['id'] ?? 'N/A'}",
                            style: GoogleFonts.quicksand(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600)),
                        Text("Mobile: ${user['mobile'] ?? 'N/A'}",
                            style: GoogleFonts.quicksand(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600)),
                        Text("Email: ${user['email'] ?? 'N/A'}",
                            style: GoogleFonts.quicksand(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600)),
                        Text("Date of Birth: ${user['dateOfBirth'] ?? 'N/A'}",
                            style: GoogleFonts.quicksand(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600)),
                        Text("Gender: ${user['gender'] ?? 'N/A'}",
                            style: GoogleFonts.quicksand(
                                fontSize: 16,
                                color: Colors.black,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 180,
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade50,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade400,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Electricity Bill Amount :",
                              style: GoogleFonts.quicksand(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w600)),
                          _buildTextField(
                              billAmountcontroller, 'Enter Bill Amount'),
                          const SizedBox(
                            height: 5,
                          ),
                          Center(
                            child: ElevatedButton(
                              onPressed: submitForm,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue[300],
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 50, vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              child: Text("Send To User",
                                  style: GoogleFonts.montserrat(
                                      fontSize: 18, color: Colors.white)),
                            ),
                          ),
                        ]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  
  }}
