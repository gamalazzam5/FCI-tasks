
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import 'profile_social_buttons.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.onAction,
    super.key,
  });

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.header,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 28,
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 58,
              backgroundColor: const Color(0xFF28495D),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/profile_image.png',
                  width: 116,
                  height: 116,
                  fit: BoxFit.cover,
                  semanticLabel: 'Bahgota  profile photo',
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      width: 116,
                      height: 116,
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 64,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Bahgota Saber',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Flutter Developer',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 16),

            ProfileSocialButtons(
              onAction: onAction,
            ),
          ],
        ),
      ),
    );
  }
}
