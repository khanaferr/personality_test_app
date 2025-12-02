import 'package:flutter/material.dart';
import 'package:personality_test_app/models/personality._model.dart';

class ResultScreen extends StatelessWidget {
  final PersonalityType resultType;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.resultType,
    required this.onRestart,
  });

  static const Map<PersonalityType, Map<String, String>> personalityData = {
    PersonalityType.adventurer: {
      'title': 'You are an Adventurer',
      'desc': 'Spontaneous, bold, and always exploring.',
    },
    PersonalityType.planner: {
      'title': 'You are a Planner',
      'desc': 'Organized, strategic, and goal-oriented.',
    },
    PersonalityType.thinker: {
      'title': 'You are a Thinker',
      'desc': 'Logical, curious, and focused on ideas.',
    },
    PersonalityType.feeler: {
      'title': 'You are a Feeler',
      'desc': 'Empathetic, warm, and guided by emotion.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final data = personalityData[resultType]!;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            data['title']!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          const Icon(
            Icons.description_outlined,
            size: 50,
            color: Colors.tealAccent,
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Text(
              data['desc']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: Colors.white70),
            ),
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF2E4F63),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text('Restart Test', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}
