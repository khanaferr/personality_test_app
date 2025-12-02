import 'package:flutter/material.dart';
import 'package:personality_test_app/models/personality._model.dart';
import 'data/questions.dart';
import 'screens/start_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const PersonalityTestApp());
}

class PersonalityTestApp extends StatefulWidget {
  const PersonalityTestApp({super.key});

  @override
  State<PersonalityTestApp> createState() => _PersonalityTestAppState();
}

class _PersonalityTestAppState extends State<PersonalityTestApp> {
  int _screenIndex = 0;
  int _questionIndex = 0;

  final Map<PersonalityType, int> _scores = {
    PersonalityType.thinker: 0,
    PersonalityType.feeler: 0,
    PersonalityType.planner: 0,
    PersonalityType.adventurer: 0,
  };

  void _startTest() {
    setState(() {
      _screenIndex = 1;
    });
  }

  void _answerQuestion(PersonalityType type) {
    setState(() {
      _scores[type] = _scores[type]! + 1;

      if (_questionIndex < questions.length - 1) {
        _questionIndex++;
      } else {
        _screenIndex = 2;
      }
    });
  }

  PersonalityType _getFinalResult() {
    var winner = PersonalityType.adventurer;
    int highestScore = -1;

    _scores.forEach((type, score) {
      if (score > highestScore) {
        highestScore = score;
        winner = type;
      }
    });
    return winner;
  }

  void _restartTest() {
    setState(() {
      _screenIndex = 0;
      _questionIndex = 0;
      _scores.updateAll((key, value) => 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen;

    if (_screenIndex == 0) {
      activeScreen = StartScreen(startTest: _startTest);
    } else if (_screenIndex == 1) {
      activeScreen = QuestionScreen(
        question: questions[_questionIndex],
        onAnswerSelected: _answerQuestion,
      );
    } else {
      activeScreen = ResultScreen(
        resultType: _getFinalResult(),
        onRestart: _restartTest,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFF2E4F63)),
      home: Scaffold(body: SafeArea(child: activeScreen)),
      debugShowMaterialGrid: false,
    );
  }
}
