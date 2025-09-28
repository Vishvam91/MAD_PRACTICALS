import 'package:flutter/material.dart';
import 'second.dart';
import 'ecommerce.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController txt1 = TextEditingController();
  TextEditingController txt2 = TextEditingController();
  var myans = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // ✅ Number inputs
            TextField(
              controller: txt1,
              decoration: const InputDecoration(
                labelText: "Enter first number",
              ),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: txt2,
              decoration: const InputDecoration(
                labelText: "Enter second number",
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            // ✅ Sum button
            ElevatedButton(
              onPressed: () {
                setState(() {
                  int num1 = int.tryParse(txt1.text) ?? 0;
                  int num2 = int.tryParse(txt2.text) ?? 0;
                  myans = (num1 + num2).toString();
                });
              },
              child: const Text("Sum"),
            ),
            const SizedBox(height: 10),

            // ✅ Navigation buttons
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SecondScreen()),
                );
              },
              child: const Text("SecondScreen"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ECommerce()),
                );
              },
              child: const Text("ECommerce Screen"),
            ),
            const SizedBox(height: 10),

            // ✅ Toast button
            ElevatedButton(
              onPressed: () {
                Fluttertoast.showToast(
                  msg: "This is Center Short Toast",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.CENTER,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  fontSize: 16.0,
                );
              },
              child: const Text("Show Toast"),
            ),

            const SizedBox(height: 20),

            // ✅ Show result
            Text(
              myans,
              style: const TextStyle(
                fontSize: 32,
                color: Color.fromARGB(255, 63, 200, 51),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
