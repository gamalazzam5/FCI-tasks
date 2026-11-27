import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/shimmer_network_image.dart';
import 'profile_social_buttons.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.name,
    required this.title,
    required this.email,
    required this.imageUrl,
    required this.onAction,
    super.key,
  });

  final String name;

  final String title;

  final String email;

  final String imageUrl;

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.header,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          children: [
            CircleAvatar(
              radius: 58,
              backgroundColor: const Color(0xFF28495D),
              child: ClipOval(
                child: ShimmerNetworkImage(
                  url: imageUrl,
                  width: 116,
                  height: 116,
                  semanticLabel: '$name profile photo',
                  errorWidget: const SizedBox(
                    width: 116,
                    height: 116,
                    child: Icon(Icons.person, color: Colors.white, size: 64),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 18),
            ),

            const SizedBox(height: 4),

            Text(
              email,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const SizedBox(height: 16),

            ProfileSocialButtons(onAction: onAction),
          ],
        ),
      ),
    );
  }
}
