import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Subject-wise IT Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: const SubjectPage(),
    );
  }
}

// Page to select subject
class SubjectPage extends StatelessWidget {
  const SubjectPage({super.key});

  final subjects = const ["DBMS", "Operating System", "Networking"];
  final icons = const [Icons.storage, Icons.computer, Icons.wifi];
  final colors = const [Colors.blue, Colors.green, Colors.orange];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("IT Quiz App", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Your Subject",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Test your IT knowledge",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: subjects.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [colors[index].withOpacity(0.8), colors[index]],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: colors[index].withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(20),
                      leading: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(icons[index], color: colors[index]),
                      ),
                      title: Text(
                        subjects[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: const Text(
                        "Tap to start quiz",
                        style: TextStyle(color: Colors.white70),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => QuizPage(subject: subjects[index], color: colors[index]),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Quiz Questions (Subject-wise)
final Map<String, List<Map<String, Object>>> quizData = {
  "DBMS": [
    {
      "question": "Which of the following is a DBMS?",
      "options": ["Windows", "Oracle", "Python", "C++"],
      "answer": "Oracle"
    },
    {
      "question": "Which normal form removes partial dependency?",
      "options": ["1NF", "2NF", "3NF", "BCNF"],
      "answer": "2NF"
    },
  ],
  "Operating System": [
    {
      "question": "Which is not an OS?",
      "options": ["Linux", "Windows", "Oracle", "MacOS"],
      "answer": "Oracle"
    },
    {
      "question": "Which scheduling is preemptive?",
      "options": ["FCFS", "SJF", "Round Robin", "Priority (Non-preemptive)"],
      "answer": "Round Robin"
    },
  ],
  "Networking": [
    {
      "question": "What does IP stand for?",
      "options": ["Internet Process", "Internet Protocol", "Internal Port", "Interface Program"],
      "answer": "Internet Protocol"
    },
    {
      "question": "Which layer is responsible for routing?",
      "options": ["Transport", "Network", "Session", "Physical"],
      "answer": "Network"
    },
  ],
};

class QuizPage extends StatefulWidget {
  final String subject;
  final Color color;
  const QuizPage({super.key, required this.subject, required this.color});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int score = 0;
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    final questions = quizData[widget.subject]!;
    final question = questions[currentIndex];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("${widget.subject} Quiz", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: widget.color,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (currentIndex + 1) / questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(widget.color),
            ),
            const SizedBox(height: 16),
            Text(
              "Question ${currentIndex + 1} of ${questions.length}",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                question['question'] as String,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: (question['options'] as List<String>).map((option) {
                  bool isSelected = selectedOption == option;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? widget.color.withOpacity(0.1) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? widget.color : Colors.grey[300]!,
                        width: 2,
                      ),
                    ),
                    child: RadioListTile<String>(
                      title: Text(
                        option,
                        style: TextStyle(
                          color: isSelected ? widget.color : Colors.black87,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                      value: option,
                      groupValue: selectedOption,
                      activeColor: widget.color,
                      onChanged: (value) {
                        setState(() {
                          selectedOption = value;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedOption != null ? () {
                  if (selectedOption == question['answer']) {
                    score++;
                  }
                  if (currentIndex < questions.length - 1) {
                    setState(() {
                      currentIndex++;
                      selectedOption = null;
                    });
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ResultPage(score: score, total: questions.length, color: widget.color),
                      ),
                    );
                  }
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.color,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  currentIndex == questions.length - 1 ? "Finish Quiz" : "Next Question",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Result Page
class ResultPage extends StatelessWidget {
  final int score;
  final int total;
  final Color color;

  const ResultPage({super.key, required this.score, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    final percentage = (score / total * 100).round();
    final isGoodScore = percentage >= 70;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Quiz Results", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: color,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isGoodScore ? Colors.green : Colors.orange,
              ),
              child: Icon(
                isGoodScore ? Icons.check : Icons.info,
                size: 60,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              isGoodScore ? "Excellent!" : "Good Try!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isGoodScore ? Colors.green : Colors.orange,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "You completed the quiz",
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            const SizedBox(height: 32),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Your Score:",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "$score/$total",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Percentage:",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "$percentage%",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const SubjectPage()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Back to Subjects",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
