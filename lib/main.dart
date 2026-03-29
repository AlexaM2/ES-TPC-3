import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const GreetingPage(),
    );
  }
}

class GreetingPage extends StatefulWidget {
  const GreetingPage({super.key});

  @override
  State<GreetingPage> createState() => _GreetingPageState();
}

class _GreetingPageState extends State<GreetingPage> {
  String _name = ""; 
  final TextEditingController _controller = TextEditingController();

  void _updateName() {
    setState(() {
      _name = _controller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Hi! My name is $_name.",
              key: const Key('display_text'),
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 40),
            TextField(
              key: const Key('name_input'),
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Type your name here",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              key: const Key('submit_button'),
              onPressed: _updateName,
              child: const Text("Update Name"),
            ),
          ],
        ),
      ),
    );
  }
}