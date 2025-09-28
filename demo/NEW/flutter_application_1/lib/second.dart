import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;

  Future<void> _playMusic() async {
    await _player.play(AssetSource("music/song.mp3")); // put your mp3 file in assets/music
    setState(() {
      _isPlaying = true;
    });
  }

  Future<void> _pauseMusic() async {
    await _player.pause();
    setState(() {
      _isPlaying = false;
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: _isPlaying ? _pauseMusic : _playMusic,
              icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
              label: Text(_isPlaying ? "Pause Music" : "Play Music"),
            ),
          ],
        ),
      ),
    );
  }
}
