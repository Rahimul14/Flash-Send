import 'package:flutter/material.dart';
import '../core/theme.dart';

class ActionCard extends StatefulWidget {
  const ActionCard(this.icon, this.title, this.subtitle, this.onTap,
      {super.key});
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  @override
  State<ActionCard> createState() => _ActionState();
}

class _ActionState extends State<ActionCard> {
  bool _down = false;
  void _press(bool v) => setState(() => _down = v);

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTapDown: (_) => _press(true),
        onTapCancel: () => _press(false),
        onTapUp: (_) => _press(false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? .95 : 1,
          duration: const Duration(milliseconds: 100),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
                color: blue, borderRadius: BorderRadius.circular(20)),
            child: DefaultTextStyle.merge(
              style: const TextStyle(color: Colors.white),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(widget.icon, color: Colors.white, size: 32),
                  const SizedBox(height: 14),
                  Text(widget.title, style: const TextStyle(fontSize: 18)),
                  Text(widget.subtitle, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      );
}
