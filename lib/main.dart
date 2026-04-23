import 'package:flutter/material.dart';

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
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: 260,
          height: 520,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.black, width: 3),
          ),
          child: Column(
            children: [

              // HEADER
              Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: const [
                    SizedBox(width: 10),
                    Dot(),
                    Dot(),
                    Dot(),
                  ],
                ),
              ),

              // IMAGE SECTION
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(child: BoxImage()),
                    SizedBox(width: 10),
                    Expanded(child: BoxImage()),
                  ],
                ),
              ),

              // ICON CARDS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    IconCard(),
                    IconCard(),
                    IconCard(),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // TEXT LINES
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Line(),
                    SizedBox(height: 8),
                    Line(short: true),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// 🔵 DOT HEADER
class Dot extends StatelessWidget {
  const Dot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 5),
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}

// 🖼 IMAGE BOX
class BoxImage extends StatelessWidget {
  const BoxImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
      ),
    );
  }
}

// 🟧 ICON CARD
class IconCard extends StatelessWidget {
  const IconCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          color: Colors.orange,
        ),
        SizedBox(height: 5),
        Container(width: 40, height: 5, color: Colors.grey),
        SizedBox(height: 5),
        Container(width: 40, height: 5, color: Colors.grey),
      ],
    );
  }
}

// 📏 TEXT LINE
class Line extends StatelessWidget {
  final bool short;
  const Line({this.short = false, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: short ? 120 : double.infinity,
      height: 5,
      color: Colors.grey,
    );
  }
}