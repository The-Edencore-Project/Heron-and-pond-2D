import 'package:flutter/material.dart';

class PondScene extends StatefulWidget {
  const PondScene({super.key});

  @override
  State<PondScene> createState() => _PondSceneState();
}

class _PondSceneState extends State<PondScene>
    with SingleTickerProviderStateMixin {
  late AnimationController _rippleController;

  @override
  void initState() {
    super.initState();
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF8FB399),
      body: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 260),
            height: 400,
            decoration: const BoxDecoration(
              color: Color(0xFF4F7A8C),
              borderRadius: BorderRadius.vertical(top: Radius.circular(80)),
            ),
          ),
          const Positioned(
            top: 200,
            left: 120,
            child: Text(
              '🦢',
              style: TextStyle(fontSize: 140),
            ),
          ),
          Positioned(
            top: 40,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.white70),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => const AlertDialog(
                    title: Text('🦢 Heron & Pond'),
                    content: Text('A quiet moment by the water.'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
