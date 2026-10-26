
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../common/section_title.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.aboutBackground,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle('About Me'),

          SizedBox(height: 12),

          Text(
            'Passionate Flutter developer with experience in '
                'building beautiful and functional mobile applications. '
                'I love creating user-friendly interfaces and solving '
                'complex problems.',
            style: TextStyle(
              color: Color(0xFF555555),
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
