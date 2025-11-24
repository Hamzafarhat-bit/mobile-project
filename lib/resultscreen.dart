import 'package:flutter/material.dart';
import 'quizscreen.dart';
import 'questions.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    double percentage = score / questions.length;


    return Scaffold(
    backgroundColor: Colors.white,
    body: Center(
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    const Text(
    'Your Score',
    style: TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
    ),
    ),
    const SizedBox(height: 30),
    SizedBox(
    width: 350,  // Bigger diameter
    height: 350,
    child: Stack(
    alignment: Alignment.center,
    children: [

    CircularProgressIndicator(
    value: 1,
    strokeWidth: 20,
    valueColor: AlwaysStoppedAnimation(Colors.grey.shade300),
    ),

    TweenAnimationBuilder<double>(
    tween: Tween<double>(begin: 0, end: percentage),
    duration: const Duration(seconds: 1),
    builder: (context, value, _) => CircularProgressIndicator(
    value: value,
    strokeWidth: 20,
    valueColor: const AlwaysStoppedAnimation(Colors.green),
    backgroundColor: Colors.transparent,
    ),
    ),

    Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Text(
    '$score',
    style: const TextStyle(
    fontSize: 100,  // Bigger font
    fontWeight: FontWeight.bold,
    color: Colors.green,
    ),
    ),

    const SizedBox(height: 150 ,width: 200),
    Text(
    '${(percentage * 100).round()}%',
    style: const TextStyle(
    fontSize: 36,
    color: Colors.green,
      fontWeight: FontWeight.w500,
    ),
    ),
    ],
    ),
    ],
    ),
    ),
    const SizedBox(height: 50),
    ElevatedButton(
    onPressed: () {
    Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const QuizScreen()),
    );
    },
    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    padding:
    const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
    ),
    child: const Text(
    'Restart Quiz',
    style: TextStyle(fontSize: 24, color: Colors.white),
    ),
    ),
    ],
    ),
    ),
    );


  }
}
