import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Bài 1: Hello World',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Center(
              child: Text(
                "Hello World",
                style: TextStyle(color: Colors.red, fontSize: 20),
              ),
            ),
            Icon(Icons.heart_broken, color: Colors.amber),
            Text(
              "Goodbye World",
              style: TextStyle(color: Colors.blue, fontSize: 40),
            )
          ],
        ),
      ),
    );
  }
}