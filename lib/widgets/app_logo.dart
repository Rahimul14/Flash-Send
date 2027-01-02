import 'package:flutter/material.dart';
import '../core/theme.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, required this.size});
  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(size * .22),
        child: Image.asset(
          'assets/icon/flashsend.png',
          width: size,
          height: size,
          errorBuilder: (_, _, _) =>
              Icon(Icons.bolt, size: size, color: skyBlue),
        ),
      );
}