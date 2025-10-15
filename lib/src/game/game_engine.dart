import 'dart:math';

import 'package:flutter/material.dart';

class Player {
  Player({required this.position, required this.size});
  Offset position;
  final Size size;

  Rect get rect =>
      Rect.fromCenter(center: position, width: size.width, height: size.height);
}

class Block {
  Block({required this.position, required this.size, required this.speed});
  Offset position;
  final Size size;
  final double speed;

  Rect get rect =>
      Rect.fromLTWH(position.dx, position.dy, size.width, size.height);
}

class GameState {
  GameState({required this.worldSize})
      : random = Random(),
        player = Player(
            position: Offset(worldSize.width / 2, worldSize.height - 60),
            size: const Size(36, 36));

  final Size worldSize;
  final Random random;
  final Player player;
  final List<Block> blocks = <Block>[];
  int score = 0;
  bool isGameOver = false;

  void reset() {
    blocks.clear();
    score = 0;
    isGameOver = false;
    player.position = Offset(worldSize.width / 2, worldSize.height - 60);
  }

  void spawnBlock() {
    final double width = 24 + random.nextInt(20).toDouble();
    final double height = 16 + random.nextInt(16).toDouble();
    final double x = random.nextDouble() * (worldSize.width - width);
    final double speed = 2.0 + random.nextDouble() * 4.0 + min(6, score / 30);
    blocks.add(Block(
        position: Offset(x, -height), size: Size(width, height), speed: speed));
  }

  void update() {
    if (isGameOver) return;

    // Occasionally spawn a block
    if (random.nextDouble() < 0.06) {
      spawnBlock();
    }

    for (final block in blocks) {
      block.position =
          Offset(block.position.dx, block.position.dy + block.speed);
    }
    blocks.removeWhere((b) => b.position.dy > worldSize.height + 40);

    // Collision detection
    for (final block in blocks) {
      if (block.rect.overlaps(player.rect)) {
        isGameOver = true;
        break;
      }
    }

    if (!isGameOver) {
      score++;
    }
  }
}

class GamePainter extends CustomPainter {
  GamePainter(this.state);

  final GameState state;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..isAntiAlias = true;

    // Background
    paint.color = const Color(0xFF0B1020);
    canvas.drawRect(Offset.zero & size, paint);

    // Player
    paint.color = const Color(0xFF4FC3F7);
    canvas.drawRRect(
      RRect.fromRectAndRadius(state.player.rect, const Radius.circular(6)),
      paint,
    );

    // Blocks
    paint.color = const Color(0xFFFF7043);
    for (final block in state.blocks) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(block.rect, const Radius.circular(4)), paint);
    }

    // Score
    final textPainter = TextPainter(
      text: TextSpan(
          text: 'Score: ${state.score}',
          style: const TextStyle(color: Colors.white, fontSize: 16)),
      textDirection: TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, const Offset(12, 12));
  }

  @override
  bool shouldRepaint(covariant GamePainter oldDelegate) => true;
}
