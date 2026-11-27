import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/shimmer/shimmer.dart';
import '../../../../../core/widgets/shimmer/shimmer_box.dart';

/// A shimmer skeleton shaped like the profile page.
class ProfileLoadingView extends StatelessWidget {
  const ProfileLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading profile',
      child: const SingleChildScrollView(
        // Prevents overflow on short screens; there is nothing to read yet
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [_HeaderSkeleton(), _BodySkeleton()],
        ),
      ),
    );
  }
}

class _HeaderSkeleton extends StatelessWidget {
  const _HeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.header,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Shimmer(
          baseColor: AppColors.shimmerHeaderBase,
          highlightColor: AppColors.shimmerHeaderHighlight,
          child: Column(
            children: [
              ShimmerBox.circle(size: 116),
              SizedBox(height: 20),
              ShimmerBox(width: 200, height: 28),
              SizedBox(height: 12),
              ShimmerBox(width: 150, height: 18),
              SizedBox(height: 10),
              ShimmerBox(width: 220, height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class _BodySkeleton extends StatelessWidget {
  const _BodySkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Shimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Statistics cards
            Row(
              children: [
                Expanded(child: ShimmerBox(height: 108, radius: 16)),
                SizedBox(width: 8),
                Expanded(child: ShimmerBox(height: 108, radius: 16)),
                SizedBox(width: 8),
                Expanded(child: ShimmerBox(height: 108, radius: 16)),
              ],
            ),
            SizedBox(height: 24),
            // About section
            ShimmerBox(height: 140, radius: 14),
          ],
        ),
      ),
    );
  }
}
