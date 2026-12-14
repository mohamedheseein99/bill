import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import 'bell_side.dart';
import 'reset_button.dart';

/// The single screen of the app: two bells and one reset button.
class BellDuelScreen extends StatefulWidget {
  const BellDuelScreen({super.key});

  @override
  State<BellDuelScreen> createState() => _BellDuelScreenState();
}

class _BellDuelScreenState extends State<BellDuelScreen> {
  static const _bellAsset = 'assets/images/bell.png';
  static const _soundAsset = 'sounds/bell.wav'; // relative to assets/

  /// The single source of truth: null = round open, 1 / 2 = winner.
  int? _selectedPlayer;

  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _player.setPlayerMode(PlayerMode.lowLatency);
    _player.setReleaseMode(ReleaseMode.stop);
    // Pre-load the sound so the first press has no start-up delay.
    unawaited(_player.setSource(AssetSource(_soundAsset)));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage(_bellAsset), context);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  /// Called on pointer-down. Dart runs events one at a time, so the first
  /// event to reach this method always wins; the check and the assignment
  /// below happen synchronously with no `await` in between.
  void _onBellPressed(int player) {
    if (_selectedPlayer != null) return; // round already decided
    _selectedPlayer = player; // 1) lock state first
    setState(() {}); //          2) repaint
    _playBell(); //              3) sound, exactly once per round
  }

  void _playBell() {
    // Fire-and-forget: never block the UI on audio.
    unawaited(_player.stop().then((_) => _player.play(AssetSource(_soundAsset))));
  }

  void _reset() {
    // No sound on reset.
    _selectedPlayer = null;
    setState(() {});
    unawaited(_player.stop());
  }

  @override
  Widget build(BuildContext context) {
    final winner = _selectedPlayer;
    return PopScope(
      canPop: false, // block accidental back-navigation during a round
      child: Scaffold(
        backgroundColor: const Color(0xFF0B0D12),
        body: Stack(
          fit: StackFit.expand,
          children: [
            Row(
              children: [
                Expanded(
                  child: BellSide(
                    asset: _bellAsset,
                    state: _stateFor(1, winner),
                    onPressed: () => _onBellPressed(1),
                  ),
                ),
                Expanded(
                  child: BellSide(
                    asset: _bellAsset,
                    state: _stateFor(2, winner),
                    onPressed: () => _onBellPressed(2),
                  ),
                ),
              ],
            ),
            // Always on top and always enabled, centered on the whole screen.
            Center(child: ResetButton(onPressed: _reset)),
          ],
        ),
      ),
    );
  }

  static BellState _stateFor(int player, int? winner) {
    if (winner == null) return BellState.ready;
    return winner == player ? BellState.winner : BellState.loser;
  }
}
