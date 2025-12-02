import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  final VoidCallback startTest;

  const StartScreen({super.key, required this.startTest});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Discover Your\nPersonality Type!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.favorite, size: 50, color: Colors.redAccent),
              SizedBox(width: 10),
              Icon(Icons.map, size: 50, color: Colors.blueAccent),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.list_alt, size: 50, color: Colors.orangeAccent),
              SizedBox(width: 10),
              Icon(Icons.psychology, size: 50, color: Colors.pinkAccent),
            ],
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: startTest,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF2E4F63),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Start Test', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
