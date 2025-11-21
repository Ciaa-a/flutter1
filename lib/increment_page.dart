import 'package:flutter/material.dart';
import 'dart:math';

class IncrementPage extends StatefulWidget {
  const IncrementPage({super.key});

  @override
  State<IncrementPage> createState() => _IncrementPageState();
}

class _IncrementPageState extends State<IncrementPage> {
  int number = 0;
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

  void increment() {
    setState(() {
      number++;
      numberColor = randomColor();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Increment")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$number", style: TextStyle(fontSize: 50, color: numberColor)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: increment,
              child: const Text("Tambah (+)"),
            ),
          ],
        ),
      ),
    );
  }
}
