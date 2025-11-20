import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Messenger Web Clone',
      home: const HomePage(),
    );
  }
}

/// ------------------------------------------------------------
/// HOME PAGE = <body> wrapper
/// ------------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Messenger Web Clone"),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity, // full width
        padding: const EdgeInsets.all(16), // like <body style="padding:16px">
        child: Row(
          // <div class="row">
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            /// COLUMN 1: Chats
            Container(
              width: 150, // column width
              padding: const EdgeInsets.all(8),
              color: Colors.grey[200], // optional background
              child: const Text(
                "Chats",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(width: 20), // space between columns
            /// COLUMN 2: Circular Logo
            Container(
              width: 150,
              padding: const EdgeInsets.all(8),
              color: Colors.grey[100], // optional background
              child: const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.blue,
                child: Icon(Icons.person, color: Colors.white, size: 30),
              ),
            ),

            const SizedBox(width: 20),

            /// COLUMN 3: New Message Icon
            Container(
              width: 150,
              padding: const EdgeInsets.all(8),
              color: Colors.grey[50],
              child: const Icon(Icons.message, size: 40, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
