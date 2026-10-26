
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';

class ProfileActions extends StatelessWidget {
  const ProfileActions({
    required this.onAction,
    super.key,
  });

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => onAction('Follow'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
            child: const Text(
              'Follow',
              textAlign: TextAlign.center,
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: TextButton(

            onPressed: () => onAction('Message'),
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFEEEEEE),
              foregroundColor: const Color(0xFF6750A4),
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
            child: const Text(
              'Message',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
