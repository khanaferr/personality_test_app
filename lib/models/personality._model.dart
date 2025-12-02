enum PersonalityType { thinker, feeler, planner, adventurer }

class Answer {
  final String text;
  final PersonalityType personality;

  Answer({required this.text, required this.personality});
}

class Question {
  final String questionText;
  final List<Answer> answers;

  Question({required this.questionText, required this.answers});
}
