import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../common/section_title.dart';

/// Shows a two line preview of the bio and expands when tapped.
class AboutSection extends StatefulWidget {
  const AboutSection({required this.bio, super.key});

  final String bio;

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  static const _duration = Duration(milliseconds: 300);

  bool _isExpanded = false;

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      expanded: _isExpanded,
      child: GestureDetector(
        onTap: _toggle,
        child: AnimatedContainer(
          duration: _duration,
          curve: Curves.easeInOut,
          padding: EdgeInsets.all(_isExpanded ? 24 : 16),
          decoration: BoxDecoration(
            color: AppColors.aboutBackground,
            borderRadius: BorderRadius.circular(_isExpanded ? 24 : 14),
          ),
          // AnimatedContainer can't animate a height that depends on the
          // text, so AnimatedSize handles the change in line count.
          child: AnimatedSize(
            duration: _duration,
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionTitle('About Me'),

                const SizedBox(height: 12),

                Text(
                  widget.bio.isEmpty ? 'No bio added yet.' : widget.bio,
                  maxLines: _isExpanded ? null : 2,
                  overflow: _isExpanded ? null : TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF555555),
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),

                Icon(
                  _isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
