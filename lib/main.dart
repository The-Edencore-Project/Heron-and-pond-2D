import 'package:flutter/material.dart';
import 'pond_scene.dart';

void main() {
  runApp(const HeronApp());
}

class HeronApp extends StatelessWidget {
  const HeronApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Heron & Pond',
      theme: ThemeData(useMaterial3: true),
      home: const PondScene(),
      debugShowCheckedModeBanner: false,
    );
  }
}
