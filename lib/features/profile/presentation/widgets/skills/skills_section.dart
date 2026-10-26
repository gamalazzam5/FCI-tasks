
import 'package:flutter/material.dart';

import '../common/section_title.dart';
import 'skill_chip.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const _skills = <({IconData icon, String label})>[
    (icon: Icons.code, label: 'Flutter'),
    (icon: Icons.design_services, label: 'UI/UX'),
    (icon: Icons.storage, label: 'Firebase'),
    (icon: Icons.api, label: 'REST API'),
    (icon: Icons.android, label: 'Android'),
    (icon: Icons.apple, label: 'iOS'),
    (icon: Icons.camera_alt, label: 'Photography'),
    (icon: Icons.music_note, label: 'Music'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Skills & Interests'),

        const SizedBox(height: 20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final skill in _skills)
              SkillChip(
                icon: skill.icon,
                label: skill.label,
              ),
          ],
        ),
      ],
    );
  }
}
