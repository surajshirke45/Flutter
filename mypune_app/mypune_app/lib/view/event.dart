import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Add this package for launching URLs

class Event extends StatefulWidget {
  const Event({super.key});

  @override
  State<Event> createState() => EventState();
}

class EventState extends State<Event> {
  final List<Map<String, String>> imgList = [
    {
      'image': 'chetas.jpg',
      'url': 'https://in.bookmyshow.com/events/dj-chetas-live-at-bombay-high/ET00420194'
    },
    {
      'image': 'maroon.jpg',
      'url': 'https://in.bookmyshow.com/events/maroon-5-india-2024/ET00417872'
    },
    {
      'image': 'shreya.jpg',
      'url': 'https://in.bookmyshow.com/events/shreya-ghoshal-live-in-concert-by-sakal/ET00415703'
    },
    {
      'image': 'camping.jpg',
      'url': 'https://in.bookmyshow.com/events/neaw-year-event-2023/ET00346031'
    },
    {
      'image': 'bassi.jpg',
      'url': 'https://in.bookmyshow.com/events/anubhav-singh-bassi-new-material/ET00355125'
    },
    {
      'image': 'circus.jpg',
      'url': 'https://in.bookmyshow.com/events/rambo-circus-pune/ET00389779'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          for (int i = 0; i < imgList.length; i += 2) // Loop for Rows
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildImageContainer(imgList[i]), // First image
                  if (i + 1 < imgList.length) // Check to avoid overflow
                    _buildImageContainer(imgList[i + 1]), // Second image
                ],
              ),
            ),
        ],
      ),
    );
  }

  // Reusable method to create an image container
  Widget _buildImageContainer(Map<String, String> imgData) {
    return GestureDetector(
      onTap: () => _launchURL(imgData['url']!), // Call URL launcher on tap
      child: Container(
        height: 300,
        width: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage("assets/images/${imgData['image']}"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  // Method to launch a URL
  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
