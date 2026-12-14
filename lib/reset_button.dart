import 'package:flutter/material.dart';

/// Circular reset button, centered over the seam between the two halves.
class ResetButton extends StatelessWidget {
  const ResetButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  static const double _size = 76;
  static const _gold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Reset',
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (_) => onPressed(),
        child: Container(
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF14171F),
            border: Border.all(color: _gold.withValues(alpha: 0.8), width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0xCC000000),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(
            Icons.refresh_rounded,
            color: Color(0xFFF5F1E6),
            size: 42,
          ),
        ),
      ),
    );
  }
}
