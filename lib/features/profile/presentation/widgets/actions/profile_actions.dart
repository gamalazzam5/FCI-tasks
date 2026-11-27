import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class ProfileActions extends StatelessWidget {
  const ProfileActions({
    required this.isFollowing,
    required this.onToggleFollow,
    required this.onMessage,
    super.key,
  });

  final bool isFollowing;

  final VoidCallback onToggleFollow;

  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: onToggleFollow,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
            child: Text(
              isFollowing ? 'Following' : 'Follow',
              textAlign: TextAlign.center,
            ),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: TextButton(
            onPressed: onMessage,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFEEEEEE),
              foregroundColor: const Color(0xFF6750A4),
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
            child: const Text('Message', textAlign: TextAlign.center),
          ),
        ),
      ],
    );
  }
}
