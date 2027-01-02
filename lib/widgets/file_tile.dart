import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'app_card.dart';

class FileTile extends StatelessWidget {
  const FileTile(this.name, this.detail, {super.key, this.trailing});
  final String name, detail;
  final Widget? trailing;

  IconData get _icon {
    final ext = name.split('.').last.toLowerCase();
    if (['jpg', 'jpeg', 'png', 'gif', 'webp'].contains(ext)) return Icons.image;
    if (['mp4', 'mkv', 'mov', 'avi'].contains(ext)) return Icons.movie;
    if (ext == 'pdf') return Icons.picture_as_pdf;
    return Icons.insert_drive_file;
  }

  @override
  Widget build(BuildContext context) => AppCard(
        child: Row(children: [
          CircleAvatar(
              backgroundColor: blue,
              child: Icon(_icon, color: Colors.white)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(detail, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          ?trailing,
        ]),
      );
}