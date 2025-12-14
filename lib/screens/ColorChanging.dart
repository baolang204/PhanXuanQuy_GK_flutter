import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangingScreen extends StatefulWidget {
  const ColorChangingScreen({super.key});

  @override
  State<ColorChangingScreen> createState() => _ColorChangingScreenState();
}

class _ColorChangingScreenState extends State<ColorChangingScreen> {
  Color bgColor = Colors.purple;

  final List<Color> listColor = [
    Colors.red,
    Colors.blue,
    Colors.orange,
    Colors.pink,
    Colors.green,
  ];

  final List<String> listColorString = [
    'red',
    'blue',
    'orange',
    'pink',
    'green',
  ];

  String currentColorName = 'purple';

  void _changeColor() {
    final rand = Random();
    final index = rand.nextInt(listColor.length);
    setState(() {
      bgColor = listColor[index];
      currentColorName = listColorString[index];
    });
  }

  void _resetColor() {
    setState(() {
      bgColor = Colors.purple;
      currentColorName = 'purple';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Bài 12: Change Background Color',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: bgColor,
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Màu hiện tại',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              currentColorName,
              style: const TextStyle(fontSize: 28, color: Colors.white),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _changeColor,
                  child: const Text('Đổi màu'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _resetColor,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
