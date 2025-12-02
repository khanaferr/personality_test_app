import 'package:personality_test_app/models/personality._model.dart';

List<Question> questions = [
  Question(
    questionText: 'How do you approach a difficult decision?',
    answers: [
      Answer(
        text: 'Make a checklist and plan it out',
        personality: PersonalityType.planner,
      ),
      Answer(
        text: 'Analyze all options logically',
        personality: PersonalityType.thinker,
      ),
      Answer(
        text: 'Go with what feels right emotionally',
        personality: PersonalityType.feeler,
      ),
      Answer(
        text: 'Take a leap and deal with results later',
        personality: PersonalityType.adventurer,
      ),
    ],
  ),
  Question(
    questionText: 'What is your ideal weekend?',
    answers: [
      Answer(
        text: 'Organizing my room and schedule',
        personality: PersonalityType.planner,
      ),
      Answer(
        text: 'Reading a book or learning something new',
        personality: PersonalityType.thinker,
      ),
      Answer(
        text: 'Spending quality time with loved ones',
        personality: PersonalityType.feeler,
      ),
      Answer(
        text: 'Going on a spontaneous road trip',
        personality: PersonalityType.adventurer,
      ),
    ],
  ),
  Question(
    questionText: 'How do you handle conflict?',
    answers: [
      Answer(
        text: 'I try to find a solution that works for everyone',
        personality: PersonalityType.planner,
      ),
      Answer(
        text: 'I analyze the facts to see who is right',
        personality: PersonalityType.thinker,
      ),
      Answer(
        text: 'I focus on how everyone is feeling',
        personality: PersonalityType.feeler,
      ),
      Answer(
        text: 'I address it directly and move on',
        personality: PersonalityType.adventurer,
      ),
    ],
  ),
];
