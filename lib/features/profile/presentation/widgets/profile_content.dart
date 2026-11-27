import 'package:flutter/material.dart';

import '../../domain/entities/user.dart';
import '../models/profile_details.dart';
import 'about/about_section.dart';
import 'actions/profile_actions.dart';
import 'header/profile_header.dart';
import 'posts/posts_section.dart';
import 'skills/skills_section.dart';
import 'statistics/statistics_section.dart';

class ProfileContent extends StatelessWidget {
  const ProfileContent({
    required this.user,
    required this.details,
    required this.isFollowing,
    required this.onToggleFollow,
    required this.onAction,
    super.key,
  });

  static const _baseFollowers = 350;

  final User user;

  final ProfileDetails details;

  final bool isFollowing;

  final VoidCallback onToggleFollow;

  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      key: const PageStorageKey<String>('profile-scroll'),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          ProfileHeader(
            name: details.name,
            title: details.title,
            email: user.email,
            imageUrl: user.imageUrl,
            onAction: onAction,
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StatisticsSection(
                  followers: _baseFollowers + (isFollowing ? 1 : 0),
                ),

                const SizedBox(height: 24),

                AboutSection(bio: details.bio),

                const SizedBox(height: 16),

                const Divider(),

                const SizedBox(height: 20),

                const SkillsSection(),

                const SizedBox(height: 32),

                ProfileActions(
                  isFollowing: isFollowing,
                  onToggleFollow: onToggleFollow,
                  onMessage: () => onAction('Message'),
                ),

                const SizedBox(height: 32),

                const PostsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
