import 'package:flutter/material.dart';
import 'questions.dart';
import 'resultscreen.dart';
import 'answercard.dart';
import 'nextbutton.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? selectedAnswerIndex;
  bool questionConfirmed = false;
  int questionIndex = 0;
  int score = 0;

  void pickAnswer(int index) {
    if (!questionConfirmed) {
      setState(() {
        selectedAnswerIndex = index;
      });
    }
  }

  void confirmAnswer() {
    if (selectedAnswerIndex != null && !questionConfirmed) {
      final question = questions[questionIndex];
      if (selectedAnswerIndex == question.correctAnswerIndex) {
        score++;
      }
      setState(() {
        questionConfirmed = true;
      });
    }
  }

  void goToNextQuestion() {
    if (questionIndex < questions.length - 1) {
      setState(() {
        questionIndex++;
        selectedAnswerIndex = null;
        questionConfirmed = false;
      });
    }
  }

  void resetQuiz() {
    setState(() {
      questionIndex = 0;
      selectedAnswerIndex = null;
      questionConfirmed = false;
      score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[questionIndex];
    bool isLastQuestion = questionIndex == questions.length - 1;


    return Scaffold(
    appBar: AppBar(
    title: const Text('Quiz'),
    centerTitle: true,
    ),
    body: Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
    children: [
    Text(
    question.question,
    textAlign: TextAlign.center,
    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
    const SizedBox(height: 20),
    Expanded(
    child: ListView.builder(
    itemCount: question.options.length,
    itemBuilder: (context, index) {
    return GestureDetector(
    onTap: () => pickAnswer(index),
    child: AnswerCard(
    currentIndex: index,
    question: question.options[index],
    isSelected: selectedAnswerIndex == index,
    selectedAnswerIndex: selectedAnswerIndex,
    correctAnswerIndex: question.correctAnswerIndex,
    questionConfirmed: questionConfirmed,
    ),
    );
    },
    ),
    ),
    const SizedBox(height: 20),
    ElevatedButton(
    onPressed: selectedAnswerIndex != null && !questionConfirmed
    ? confirmAnswer
        : null,
    child: const Text("Confirm Answer"),
    ),
    const SizedBox(height: 10),
    isLastQuestion
    ? RectangularButton(
    onPressed: questionConfirmed
    ? () {
    Navigator.of(context).pushReplacement(
    MaterialPageRoute(
    builder: (_) => ResultScreen(score: score),
    ),
    );
    }
        : null,
    label: 'Finish',
    )
        : RectangularButton(
    onPressed: questionConfirmed ? goToNextQuestion : null,
    label: 'Next',
    ),
    const SizedBox(height: 10),
    ElevatedButton(
    onPressed: questionConfirmed
    ? null
        : () {
    setState(() {
    selectedAnswerIndex = null;
    });
    },
    child: const Text("Clear Answer"),
    ),
    ],
    ),
    ),
    );


  }
}
