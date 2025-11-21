// import 'package:flutter/material.dart';
// import 'dart:math'; // tambahan untuk random warna

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   Color _numberColor = Colors.black; // warna awal angka
//   final Random _random = Random(); // untuk random warna

//   Color _getRandomColor() {
//     return Color.fromARGB(
//       255,
//       _random.nextInt(256),
//       _random.nextInt(256),
//       _random.nextInt(256),
//     );
//   }

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//       _numberColor = _getRandomColor(); // ubah warna angka
//     });
//   }

//   void _decrementCounter() {
//     setState(() {
//       if (_counter > 0) {
//         _counter--;
//         _numberColor = _getRandomColor(); // ubah warna angka
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(widget.title),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium!.copyWith(
//                 color: _numberColor, // warna dinamis
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           FloatingActionButton(
//             onPressed: _decrementCounter,
//             tooltip: 'Decrement',
//             child: const Icon(Icons.remove),
//           ),
//           const SizedBox(width: 16),
//           FloatingActionButton(
//             onPressed: _incrementCounter,
//             tooltip: 'Increment',
//             child: const Icon(Icons.add),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'increment_page.dart';
import 'decrement_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Utama")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const IncrementPage(),
                  ),
                );
              },
              child: const Text("Pergi ke Halaman Increment"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DecrementPage(),
                  ),
                );
              },
              child: const Text("Pergi ke Halaman Decrement"),
            ),
          ],
        ),
      ),
    );
  }
}
