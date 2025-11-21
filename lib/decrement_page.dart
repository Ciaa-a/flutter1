import 'package:flutter/material.dart';
import 'dart:math';

class DecrementPage extends StatefulWidget {
  const DecrementPage({super.key});

  @override
  State<DecrementPage> createState() => _DecrementPageState();
}

class _DecrementPageState extends State<DecrementPage> {
  int number = 100; // bisa mulai dari nilai berapa aja
  Color numberColor = Colors.black;
  final Random random = Random();

  Color randomColor() {
    return Color.fromARGB(
      255,
      random.nextInt(256),
      random.nextInt(256),
      random.nextInt(256),
    );
  }

  void decrement() {
    setState(() {
      if (number > 0) {
        number--;
        numberColor = randomColor();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Decrement")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$number", style: TextStyle(fontSize: 50, color: numberColor)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: decrement,
              child: const Text("Kurang (−)"),
            ),
          ],
        ),
      ),
    );
  }
}
