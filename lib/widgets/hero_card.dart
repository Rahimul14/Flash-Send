import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'pulse_logo.dart';

class HeroCard extends StatelessWidget {
  const HeroCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 26),
    decoration: BoxDecoration(
      gradient: brandGradient,
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Column(
      children: [
        PulseLogo(),
        SizedBox(height: 0),
        Text(
          'Ready to Share',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Fast local transfer, no internet needed',
          style: TextStyle(color: Colors.white70),
        ),
      ],
    ),
  );
}
