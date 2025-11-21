import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onLike;
  final VoidCallback onComment;
  final VoidCallback onShare;

  const ActionButtons({
    Key? key,
    required this.onLike,
    required this.onComment,
    required this.onShare,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(FontAwesomeIcons.heart, color: Colors.red, size: 30),
          onPressed: onLike,
        ),
        const SizedBox(height: 12),
        IconButton(
          icon: const Icon(FontAwesomeIcons.comment, color: Colors.white, size: 30),
          onPressed: onComment,
        ),
        const SizedBox(height: 12),
        IconButton(
          icon: const Icon(FontAwesomeIcons.share, color: Colors.white, size: 30),
          onPressed: onShare,
        ),
      ],
    );
  }
}
