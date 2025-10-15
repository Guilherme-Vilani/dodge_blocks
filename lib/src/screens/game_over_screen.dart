import 'package:flutter/material.dart';

import 'package:dodge_blocks/src/screens/game_screen.dart';
import 'package:dodge_blocks/src/screens/home_screen.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key, required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Game Over',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('Pontuação: $score',
                  style: const TextStyle(color: Colors.white70, fontSize: 18)),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (_) => const GameScreen()));
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Jogar de novo'),
                  ),
                  OutlinedButton.icon(
                    style:
                        OutlinedButton.styleFrom(foregroundColor: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                        (route) => false,
                      );
                    },
                    icon: const Icon(Icons.home),
                    label: const Text('Menu'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
