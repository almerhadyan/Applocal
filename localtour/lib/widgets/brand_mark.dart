import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.light = false});

  final bool light;

  @override
  Widget build(BuildContext context) {
    final foreground = light ? Colors.white : ink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 39,
          height: 39,
          decoration: BoxDecoration(
            color: light ? Colors.white.withValues(alpha: 0.18) : burntOrange,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.explore_rounded, color: Colors.white, size: 23),
        ),
        const SizedBox(width: 10),
        Text(
          'Jelajah Nusantara',
          style: TextStyle(
            color: foreground,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
