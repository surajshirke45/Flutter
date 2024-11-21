
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      height: 55,
      color: Colors.blue.shade600,
      buttonBackgroundColor: Colors.blue.shade600,
      backgroundColor: Colors.white,
      animationCurve: Curves.easeInOut,
      animationDuration: const Duration(milliseconds: 500),
      items: const [
        Icon(Icons.home, size: 30, color: Colors.black),
        Icon(Icons.description_sharp, size: 30, color: Colors.black),
        Icon(Icons.forum_outlined, size: 30, color: Colors.black),
      ],
      index: currentIndex,
      onTap: onTap,
    );
  }
}