
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(
      this.text, {
        super.key,
      });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
