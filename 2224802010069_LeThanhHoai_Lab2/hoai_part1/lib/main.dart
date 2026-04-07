import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Scaffold(body: LayoutApp()));
  }
}

class LayoutApp extends StatelessWidget {
  const LayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Task 3 – Thêm Padding
    // return Column(
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("I'm in a Column and Centered. The below is a row."),

          const SizedBox(height: 20),
          //// TASK 1: Căn giữa Row
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            mainAxisAlignment: MainAxisAlignment.center,
            // Task 4 – Bỏ loop (nếu có) → viết tay Container
            children: [
              // for (var color in [Colors.red, Colors.green, Colors.blue])
              //   Container(width: 100, height: 100, color: color),
              Container(width: 100, height: 100, color: Colors.red),
              const SizedBox(width: 10),
              Container(width: 100, height: 100, color: Colors.green),
              const SizedBox(width: 10),
              Container(width: 100, height: 100, color: Colors.blue),
            ],
          ),

          const SizedBox(height: 20),
          // Task 2 – Sửa Stack → topLeft
          Stack(
            alignment: Alignment.topLeft,
            // alignment: Alignment.topLeft,
            children: [
              Container(width: 300, height: 200, color: Colors.yellow),
              const Text(
                "Stacked on Yellow Box",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
