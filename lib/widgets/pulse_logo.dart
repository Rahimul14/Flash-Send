import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Static logo in the center with expanding, fading radiation rings —
/// same style as the Radar widget's rings.
class PulseLogo extends StatefulWidget {
  const PulseLogo({super.key});
  @override
  State<PulseLogo> createState() => _PulseState();
}

class _PulseState extends State<PulseLogo> with SingleTickerProviderStateMixin {
  late final _anim = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  Widget _ring(double t) => Container(
    width: 70 + 170 * t,
    height: 70 + 170 * t,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: skyBlue.withValues(alpha: .10 * (1 - t)),
      border: Border.all(color: skyBlue.withValues(alpha: 1 - t), width: 2),
    ),
  );

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 270,
    width: 270,
    child: Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _anim,
          builder: (_, _) => Stack(
            alignment: Alignment.center,
            children: [
              for (var i = 0; i < 3; i++) _ring((_anim.value + i / 3) % 1),
            ],
          ),
        ),
        Image.asset(
          'assets/splash/splash.png',
          width: 170,
          height: 170,
          fit: BoxFit.contain,
        ),
      ],
    ),
  );
}
