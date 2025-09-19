import 'package:flutter/material.dart';
import 'package:jistis_app/jisti_meet.dart';
import 'jitsi_ui_page.dart'; // Import the JitsiUIPage file

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Navigate to the JitsiUIPage when pressed
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const JitsiDemoPage()),
            );
          },
          child: const Text("Start Jitsi Meeting"),
        ),
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const HomePage(),
    );
  }
}
