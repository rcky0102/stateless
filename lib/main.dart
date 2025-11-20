import 'package:flutter/material.dart';
import 'package:stateless/alignments.dart';
import 'package:stateless/mybuild.dart';
import 'package:stateless/page1.dart';
import 'package:stateless/socialmedia.dart';
import 'package:stateless/stateless.dart';
import 'package:stateless/template.dart';
import 'package:stateless/try.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Page1(),
    );
  }
}
