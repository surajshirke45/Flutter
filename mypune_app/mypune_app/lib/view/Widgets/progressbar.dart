import 'package:flutter/material.dart';

class Progressbar extends StatelessWidget {
  const Progressbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.8),
      body: Center(
        child: CircularProgressIndicator(
          //strokeWidth: 8,
          color: Colors.blueAccent,
          backgroundColor: Colors.grey[800],
        ),
      ),
    );
  }
}
