import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Management Exercise',
      home: CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  // Step 1: List of 5+ colors
  List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.purple,
    Colors.orange,
    Colors.teal,
  ];

  // Step 2: Track current background color
  Color currentColor = Colors.white;

  void _increment() {
    setState(() {
      counter++;
      // Step 3: Cycle through colors on each press
      currentColor = colors[counter % colors.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    // Step 4: Determine text color based on background brightness
    Color textColor = currentColor.computeLuminance() > 0.5
        ? Colors.black
        : Colors.white;

    return Scaffold(
      backgroundColor: currentColor, // Step 4: Set background color
      appBar: AppBar(title: Text("Counter + Color Exercise")),
      body: Center(
        child: Text(
          'Count: $counter',
          style: TextStyle(
            fontSize: 24,
            color: textColor, // Optional: readable text color
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
