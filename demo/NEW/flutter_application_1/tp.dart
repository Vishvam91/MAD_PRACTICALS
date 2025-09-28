import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MyScreen1();
  }
}

//Stateful
class MyScreen1 extends StatefulWidget {
  const MyScreen1({super.key});

  @override
  State<MyScreen1> createState() => _MyScreen1State();
}

class _MyScreen1State extends State<MyScreen1> {
  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.amber);
  }
}
