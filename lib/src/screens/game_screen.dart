import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'package:dodge_blocks/src/ads/ad_manager.dart';
import 'package:dodge_blocks/src/game/game_engine.dart';
import 'package:dodge_blocks/src/screens/game_over_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  late GameState _state;
  Timer? _timer;
  InterstitialAd? _interstitial;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Size size = MediaQuery.of(context).size;
    _state = GameState(worldSize: size);
    _start();
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 16), (t) {
      setState(() {
        _state.update();
        if (_state.isGameOver) {
          _onGameOver();
        }
      });
    });
  }

  Future<void> _onGameOver() async {
    _timer?.cancel();
    _interstitial ??= await AdManager.loadInterstitial();
    if (_interstitial != null) {
      _interstitial!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _interstitial = null;
          _gotoGameOver();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _interstitial = null;
          _gotoGameOver();
        },
      );
      _interstitial!.show();
    } else {
      _gotoGameOver();
    }
  }

  void _gotoGameOver() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => GameOverScreen(score: _state.score)),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _interstitial?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),
      body: GestureDetector(
        onPanUpdate: (d) {
          final double newX = (_state.player.position.dx + d.delta.dx)
              .clamp(18.0, _state.worldSize.width - 18.0)
              .toDouble();
          _state.player.position = Offset(newX, _state.player.position.dy);
        },
        child: CustomPaint(
          painter: GamePainter(_state),
          size: Size.infinite,
        ),
      ),
    );
  }
}
