import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';

import '../../../../../core/di/injection.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/widgets/either_future_view.dart';
import '../../../domain/entities/post.dart';
import '../../../domain/usecases/get_user_posts_usecase.dart';
import '../common/section_title.dart';
import '../loading/posts_loading_view.dart';
import 'post_card.dart';

class PostsSection extends StatefulWidget {
  const PostsSection({super.key});

  @override
  State<PostsSection> createState() => _PostsSectionState();
}

class _PostsSectionState extends State<PostsSection> {
  late Future<Either<Failure, List<Post>>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = getIt<GetUserPostsUseCase>()();
  }

  void _retry() {
    setState(() {
      _postsFuture = getIt<GetUserPostsUseCase>()();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle('Posts'),

        const SizedBox(height: 12),

        EitherFutureView<List<Post>>(
          future: _postsFuture,
          onRetry: _retry,
          loadingView: const PostsLoadingView(),
          builder: (context, posts) {
            if (posts.isEmpty) {
              return const Text('No posts yet.');
            }

            // The profile page scrolls as a whole, so this list must not
            // scroll on its own.
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: posts.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) => PostCard(post: posts[index]),
            );
          },
        ),
      ],
    );
  }
}
