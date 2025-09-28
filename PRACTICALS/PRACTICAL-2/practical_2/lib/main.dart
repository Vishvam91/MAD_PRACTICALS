  import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kids Math Game',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        title: Text('Math Learning for Kids'),
        backgroundColor: Colors.blue[300],
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 30),
            Text(
              'What do you want to practice?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Colors.blue[800],
              ),
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: _buildButton(context, 'Addition', '+', Colors.green, 'add'),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildButton(context, 'Subtraction', '-', Colors.orange, 'sub'),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildButton(context, 'Multiplication', 'x', Colors.purple, 'mul'),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: _buildButton(context, 'Division', '÷', Colors.red, 'div'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String title, String symbol, Color color, String type) {
    return SizedBox(
      height: 120,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => GamePage(type: type, title: title)),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              symbol,
              style: TextStyle(fontSize: 40, color: Colors.white),
            ),
            SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(fontSize: 16, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  final String type;
  final String title;

  const GamePage({super.key, required this.type, required this.title});

  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  int num1 = 0;
  int num2 = 0;
  int answer = 0;
  List<int> choices = [];
  int score = 0;
  int total = 0;
  bool answered = false;
  int? selectedChoice;
  Random random = Random();

  @override
  void initState() {
    super.initState();
    generateQuestion();
  }

  void generateQuestion() {
    setState(() {
      answered = false;
      selectedChoice = null;
      
      if (widget.type == 'add') {
        num1 = random.nextInt(50) + 1;
        num2 = random.nextInt(50) + 1;
        answer = num1 + num2;
      } else if (widget.type == 'sub') {
        num1 = random.nextInt(50) + 20;
        num2 = random.nextInt(num1 - 1) + 1;
        answer = num1 - num2;
      } else if (widget.type == 'mul') {
        num1 = random.nextInt(12) + 1;
        num2 = random.nextInt(12) + 1;
        answer = num1 * num2;
      } else {
        num2 = random.nextInt(10) + 2;
        answer = random.nextInt(15) + 1;
        num1 = num2 * answer;
      }
      
      choices = [answer];
      while (choices.length < 4) {
        int wrong = answer + random.nextInt(20) - 10;
        if (wrong > 0 && !choices.contains(wrong)) {
          choices.add(wrong);
        }
      }
      choices.shuffle();
    });
  }

  void checkAnswer(int choice) {
    setState(() {
      selectedChoice = choice;
      answered = true;
      total++;
      if (choice == answer) {
        score++;
      }
    });
    
    Future.delayed(Duration(seconds: 2), () {
      generateQuestion();
    });
  }

  String getSymbol() {
    switch (widget.type) {
      case 'add': return '+';
      case 'sub': return '-';
      case 'mul': return 'x';
      case 'div': return '÷';
      default: return '+';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.blue[300],
        actions: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text('$score/$total', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Text(
                '$num1 ${getSymbol()} $num2 = ?',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: 40),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.5,
              children: choices.map((choice) {
                Color buttonColor = Colors.blue[400]!;
                if (answered) {
                  if (choice == answer) {
                    buttonColor = Colors.green;
                  } else if (choice == selectedChoice && choice != answer) {
                    buttonColor = Colors.red;
                  }
                }
                
                return ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(choice),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    choice.toString(),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 30),
            if (answered)
              Text(
                selectedChoice == answer ? 'Great job!' : 'Try the next one!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: selectedChoice == answer ? Colors.green[700] : Colors.orange[700],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
