import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const RockPaperScissorsApp());
}

class RockPaperScissorsApp extends StatelessWidget {
  const RockPaperScissorsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissors',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const GamePage(),
      debugShowCheckedModeBanner: false, 
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final List<String> choices = ['✊', '✌️', '🖐️'];
  String playerChoice = '❓';
  String computerChoice = '❓';
  int playerScore = 0;
  int computerScore = 0;
  String resultMessage = '';

  void play(String choice) {
    String compChoice = choices[Random().nextInt(3)];

    setState(() {
      playerChoice = choice;
      computerChoice = compChoice;
      if (playerChoice == compChoice) {
        resultMessage = "It's a Tie 😐";
      } else if ((playerChoice == '✊' && compChoice == '✌️') ||
          (playerChoice == '✌️' && compChoice == '🖐️') ||
          (playerChoice == '🖐️' && compChoice == '✊')) {
        resultMessage = "You Win 🎉";
        playerScore++;
      } else {
        resultMessage = "You Lose 😢";
        computerScore++;
      }
    });
  }

  void resetGame() {
    setState(() {
      playerChoice = '❓';
      computerChoice = '❓';
      playerScore = 0;
      computerScore = 0;
      resultMessage = '';
    });
  }

  Widget choiceButton(String choice, String imagePath) {
    return GestureDetector(
      onTap: () => play(choice),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.asset(imagePath, width: 60, height: 60),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[300],
      appBar: AppBar(
        title: const Text(
          "Rock Paper Scissors",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue[700],
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Let's Play Rock Paper Scissors!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 25),

              Text(
                'You: $playerChoice',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Computer: $computerChoice',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  choiceButton('✊', 'assets/images/rock.png'),
                  choiceButton('✌️', 'assets/images/scissors.png'),
                  choiceButton('🖐️', 'assets/images/paper.png'),
                ],
              ),
              const SizedBox(height: 25),

              Text(
                resultMessage,
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              Text(
                'Your Score: $playerScore   Computer Score: $computerScore',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              IconButton(
                icon: const Icon(Icons.refresh, size: 36, color: Colors.white),
                onPressed: resetGame,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
