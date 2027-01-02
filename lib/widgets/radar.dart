import 'dart:math';

import 'package:flutter/material.dart';

import '../core/theme.dart';

class Radar extends StatefulWidget {
  const Radar({super.key, required this.devices, required this.onTap});
  final Map<String, String> devices; // ip -> name
  final void Function(String ip) onTap;
  @override
  State<Radar> createState() => _RadarState();
}

class _RadarState extends State<Radar> with SingleTickerProviderStateMixin {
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
    width: 80 + 240 * t,
    height: 80 + 240 * t,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: skyBlue.withValues(alpha: .10 * (1 - t)),
      border: Border.all(color: skyBlue.withValues(alpha: 1 - t), width: 2),
    ),
  );

  Widget _device(int i, MapEntry<String, String> d) {
    final angle = i * 2.4 - pi / 2;
    final radius = i.isEven ? .75 : .55;
    return Align(
      alignment: Alignment(cos(angle) * radius, sin(angle) * radius),
      child: GestureDetector(
        onTap: () => widget.onTap(d.key),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: darkBlue,
              child: Icon(Icons.smartphone, color: Colors.white),
            ),
            SizedBox(
              width: 80,
              child: Text(
                d.value,
                maxLines: 1,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox.square(
      dimension: 320,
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
          CircleAvatar(
            radius: 36,
            backgroundColor: blue,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Image.asset(
                'assets/splash/splash.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          for (final (i, d) in widget.devices.entries.take(6).indexed)
            _device(i, d),
        ],
      ),
    ),
  );
}
