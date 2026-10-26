
import 'package:flutter/material.dart';

import 'about/about_section.dart';
import 'actions/profile_actions.dart';
import 'header/profile_header.dart';
import 'skills/skills_section.dart';
import 'statistics/statistics_section.dart';

class ProfileContent extends StatelessWidget {
  const ProfileContent({
    required this.onAction,
    super.key,
  });

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      key: const PageStorageKey<String>('profile-scroll'),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          ProfileHeader(
            onAction: onAction,
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              20,
              16,
              96,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const StatisticsSection(),

                const SizedBox(height: 24),

                const AboutSection(),

                const SizedBox(height: 16),

                const Divider(),

                const SizedBox(height: 20),

                const SkillsSection(),

                const SizedBox(height: 32),

                ProfileActions(
                  onAction: onAction,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
