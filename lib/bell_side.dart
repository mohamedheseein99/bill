import 'package:flutter/material.dart';

enum BellState { ready, winner, loser }

/// One contestant's half of the screen.
///
/// Uses a [Listener] (pointer-down) instead of a tap gesture so the press is
/// registered the instant the finger touches the glass, with no tap-recognizer
/// delay. Layout never changes between states; only colors/opacity animate.
class BellSide extends StatelessWidget {
  const BellSide({
    super.key,
    required this.asset,
    required this.state,
    required this.onPressed,
  });

  final String asset;
  final BellState state;
  final VoidCallback onPressed;

  static const _gold = Color(0xFFFFC83D);
  static const _anim = Duration(milliseconds: 220);

  @override
  Widget build(BuildContext context) {
    final isWinner = state == BellState.winner;
    final isLoser = state == BellState.loser;

    return Listener(
      behavior: HitTestBehavior.opaque,
      onPointerDown: (_) => onPressed(),
      child: AnimatedContainer(
        duration: _anim,
        curve: Curves.easeOut,
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: RadialGradient(
            radius: 0.9,
            colors: isWinner
                ? const [Color(0xFF3A2E10), Color(0xFF16130A)]
                : const [Color(0xFF1B1F2A), Color(0xFF0E1016)],
          ),
          border: Border.all(
            color: isWinner ? _gold : const Color(0xFF242938),
            width: isWinner ? 4 : 1.5,
          ),
          boxShadow: isWinner
              ? [
                  BoxShadow(
                    color: _gold.withValues(alpha: 0.55),
                    blurRadius: 40,
                    spreadRadius: 4,
                  ),
                ]
              : const [],
        ),
        child: AnimatedOpacity(
          duration: _anim,
          curve: Curves.easeOut,
          opacity: isLoser ? 0.22 : 1.0,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Image.asset(
                asset,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.medium,
                gaplessPlayback: true,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
