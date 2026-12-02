import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class CopyrightFooter extends StatelessWidget {
  const CopyrightFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      '© 2026 Almer · All rights reserved',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: muted,
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
