import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const PaginationExample(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PaginationExample extends StatefulWidget {
  const PaginationExample({super.key});

  @override
  State<PaginationExample> createState() => _PaginationExampleState();
}

class _PaginationExampleState extends State<PaginationExample> {
  late PageController _pageController;

  Color randomColor = Colors.white;
  int count = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  void changeColor(int increaseBy) {
    setState(() {
      randomColor = Color(
        (Random().nextDouble() * 0xFFFFFF).toInt(),
      ).withOpacity(1.0);

      count += increaseBy;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Halaman 1", style: TextStyle(fontSize: 24)),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton(
                    onPressed: () => _pageController.jumpToPage(1),
                    child: const Text("Ke Halaman 2"),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton(
                    onPressed: () => _pageController.jumpToPage(2),
                    child: const Text("Ke Halaman 3"),
                  ),
                ),
              ],
            ),
          ),

          Container(
            color: randomColor,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Halaman 2", style: TextStyle(fontSize: 24)),
                  const SizedBox(height: 10),
                  Text("Number: $count", style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () => changeColor(1),
                    child: const Text("increment"),
                  ),
                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () => _pageController.jumpToPage(0),
                    child: const Text("Back ke Halaman 1"),
                  ),
                ],
              ),
            ),
          ),

          Container(
            color: randomColor,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Halaman 3", style: TextStyle(fontSize: 24)),
                const SizedBox(height: 10),
                Text("Number: $count", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () => changeColor(-1),
                  child: const Text("Decrement"),
                ),
                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () => _pageController.jumpToPage(0),
                  child: const Text("Back ke Halaman 1"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
