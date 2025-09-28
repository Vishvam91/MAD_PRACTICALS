import 'package:flutter/material.dart';

void main() {
  runApp(const SpellingMatchApp());
}

class SpellingMatchApp extends StatelessWidget {
  const SpellingMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spelling Match',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const GameScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int score = 0;
  String? selectedWord;
  String? selectedEmoji;

  final Map<String, String> items = {
    '🐱': 'CAT',
    '🐶': 'DOG', 
    '🐠': 'FISH',
    '🐦': 'BIRD',
    '🌳': 'TREE',
    '☀️': 'SUN',
  };

  late List<String> emojis;
  late List<String> words;

  @override
  void initState() {
    super.initState();
    _setupGame();
  }

  void _setupGame() {
    emojis = items.keys.toList()..shuffle();
    words = items.values.toList()..shuffle();
    selectedWord = null;
    selectedEmoji = null;
  }

  void _selectEmoji(String emoji) {
    setState(() {
      selectedEmoji = emoji;
      _checkMatch();
    });
  }

  void _selectWord(String word) {
    setState(() {
      selectedWord = word;
      _checkMatch();
    });
  }

  void _checkMatch() {
    if (selectedEmoji != null && selectedWord != null) {
      if (items[selectedEmoji] == selectedWord) {
        setState(() {
          score += 10;
          emojis.remove(selectedEmoji);
          words.remove(selectedWord);
          selectedEmoji = null;
          selectedWord = null;
        });
        
        if (emojis.isEmpty) {
          _showWinDialog();
        }
      } else {
        setState(() {
          selectedEmoji = null;
          selectedWord = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Try again!'),
            duration: Duration(seconds: 1),
          ),
        );
      }
    }
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Great Job!'),
        content: Text('You scored $score points!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                score = 0;
                _setupGame();
              });
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Game'),
        backgroundColor: Colors.blue.shade100,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Score: $score',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Tap an emoji, then tap its matching word',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'Pictures',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.builder(
                            itemCount: emojis.length,
                            itemBuilder: (context, index) {
                              final emoji = emojis[index];
                              final isSelected = selectedEmoji == emoji;
                              return Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                child: Card(
                                  color: isSelected ? Colors.blue.shade100 : null,
                                  child: ListTile(
                                    title: Text(
                                      emoji,
                                      style: const TextStyle(fontSize: 32),
                                      textAlign: TextAlign.center,
                                    ),
                                    onTap: () => _selectEmoji(emoji),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'Words',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.builder(
                            itemCount: words.length,
                            itemBuilder: (context, index) {
                              final word = words[index];
                              final isSelected = selectedWord == word;
                              return Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                child: Card(
                                  color: isSelected ? Colors.green.shade100 : null,
                                  child: ListTile(
                                    title: Text(
                                      word,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    onTap: () => _selectWord(word),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}