import 'package:flutter/material.dart';

import 'statistic_card.dart';

/// The statistics cards. They fade in when first shown, which happens once the
/// profile data has loaded.
class StatisticsSection extends StatefulWidget {
  const StatisticsSection({required this.followers, super.key});

  final int followers;

  @override
  State<StatisticsSection> createState() => _StatisticsSectionState();
}

class _StatisticsSectionState extends State<StatisticsSection> {
  double _opacity = 0;

  @override
  void initState() {
    super.initState();
    // AnimatedOpacity only animates a change, so start hidden and show the
    // cards after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      setState(() {
        _opacity = 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _opacity,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeIn,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: StatisticCard(value: '120', label: 'Posts'),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: StatisticCard(
              value: '${widget.followers}',
              label: 'Followers',
            ),
          ),

          const SizedBox(width: 8),

          const Expanded(
            child: StatisticCard(value: '180', label: 'Following'),
          ),
        ],
      ),
    );
  }
}
