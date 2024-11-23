import 'package:flutter/material.dart';

class NewsTopbar extends StatefulWidget {
  final Function(int) onTabSelected; // Pass selected index to parent

  const NewsTopbar({required this.onTabSelected, super.key});

  @override
  NewsTopBarState createState() => NewsTopBarState();
}

class NewsTopBarState extends State<NewsTopbar> {
  final List<String> contents = [
    "All",
    "Events",
    "Articles",
    "Survey/poll",
    "Competition"
  ];
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: contents.length,
        itemBuilder: (BuildContext context, int index) {
          bool isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index; // Update the selected tab locally
              });
              widget.onTabSelected(index); // Notify parent of the selected tab
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              margin: const EdgeInsets.symmetric(horizontal: 10.0),
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              decoration: BoxDecoration(
                color: isSelected ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(30.0),
                border: Border.all(
                  color: Colors.black,
                  width: 1.5,
                ),
              ),
              child: Center(
                child: Text(
                  contents[index],
                  style: TextStyle(
                    fontSize: 14.0,
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
