
import 'package:flutter/material.dart';

import 'statistic_card.dart';

class StatisticsSection extends StatelessWidget {
  const StatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: StatisticCard(
            value: '120',
            label: 'Posts',
          ),
        ),

        SizedBox(width: 8),

        Expanded(
          child: StatisticCard(
            value: '350',
            label: 'Followers',
          ),
        ),

        SizedBox(width: 8),

        Expanded(
          child: StatisticCard(
            value: '180',
            label: 'Following',
          ),
        ),
      ],
    );
  }
}
