import 'package:flutter/material.dart';

class PollPage extends StatefulWidget {
  const PollPage({super.key});

  @override
  _PollPageState createState() => _PollPageState();
}

class _PollPageState extends State<PollPage> {
  // Poll options
  List<String> pollOptions = [
    'Downy Mildew',
    'Late Blight',
    'Powdery Mildew',
    'Verticillium Wilt',
  ];

  // Handle when a user selects an option (no visual feedback)
  void _selectOption(int index) {
    // No need to update any visual state
    // Simply execute some action on selection if needed (like storing the selected option)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // Wrap the body to allow scrolling
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'What is the name of the potato disease that has caused substantial damage to potato crops across various districts of Punjab?',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              // Poll options with fixed height to maintain consistent size
              for (int i = 0; i < pollOptions.length; i++)
                GestureDetector(
                  onTap: () => _selectOption(i), // Handle option selection
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    padding: const EdgeInsets.all(16.0),
                    height: 70, // Set fixed height for consistent size
                    decoration: BoxDecoration(
                      color: Colors.white, // No color change on selection
                      border: Border.all(
                        color: Colors.grey, // Normal border color
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      // Center the text vertically and horizontally
                      child: Text(
                        pollOptions[i],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
