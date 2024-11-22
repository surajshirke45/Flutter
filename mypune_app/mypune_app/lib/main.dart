import 'package:firebase_core/firebase_core.dart';
import "package:flutter/material.dart";
import 'package:mypune_app/view/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyA3Y3X4k2XtGvZZa4AogXXIhd_ycd4NhF4",
        appId: "68548677013",
        messagingSenderId: "1:68548677013:android:d770705f9f178f8fec3a9c",
        projectId: "mypuneapp-5437f",
        storageBucket: "mypuneapp-5437f.firebasestorage.app"),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      title: "MyPune App",
    );
  }
}
