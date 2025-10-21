import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const BiggerNumberGame());
}

class BiggerNumberGame extends StatelessWidget {
  const BiggerNumberGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bigger Number Game',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int leftNumber = 0;
  int rightNumber = 0;
  int score = 0;
  String message = "Press the button of the larger number!";

  final Random random = Random();

  @override
  void initState() {
    super.initState();
    _generateNumbers();
  }

  void _generateNumbers() {
    setState(() {
      leftNumber = random.nextInt(100);
      rightNumber = random.nextInt(100);
      // ensure both are not equal
      while (leftNumber == rightNumber) {
        rightNumber = random.nextInt(100);
      }
      message = "Press the button of the larger number!";
    });
  }

  void _checkAnswer(bool choseLeft) {
    bool isCorrect = (choseLeft && leftNumber > rightNumber) ||
        (!choseLeft && rightNumber > leftNumber);

    setState(() {
      if (isCorrect) {
        message = "✅ Correct!";
        score++;
      } else {
        message = "❌ Wrong!";
        score--;
      }
    });

    Future.delayed(const Duration(seconds: 1), _generateNumbers);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bigger Number Game!"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              message,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _checkAnswer(true),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(24),
                    textStyle: const TextStyle(fontSize: 24),
                  ),
                  child: Text(leftNumber.toString()),
                ),
                ElevatedButton(
                  onPressed: () => _checkAnswer(false),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(24),
                    textStyle: const TextStyle(fontSize: 24),
                  ),
                  child: Text(rightNumber.toString()),
                ),
              ],
            ),
            Text(
              "Points: $score",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
