import 'package:flutter/material.dart';

import '../../../../../core/widgets/shimmer/shimmer.dart';
import '../../../../../core/widgets/shimmer/shimmer_box.dart';

class PostsLoadingView extends StatelessWidget {
  const PostsLoadingView({super.key});

  static const _placeholderCount = 3;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading posts',
      child: Shimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < _placeholderCount; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: ShimmerBox(height: 120, radius: 14),
              ),
          ],
        ),
      ),
    );
  }
}
