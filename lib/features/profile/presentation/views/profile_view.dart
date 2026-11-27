import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/widgets/either_future_view.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_user_usecase.dart';
import '../models/profile_details.dart';
import '../widgets/layout/profile_fab.dart';
import '../widgets/loading/profile_loading_view.dart';
import '../widgets/profile_content.dart';
import 'edit_profile_view.dart';

const _defaultTitle = 'Flutter Developer';

const _defaultBio =
    'Passionate Flutter developer with experience in '
    'building beautiful and functional mobile applications. '
    'I love creating user-friendly interfaces and solving '
    'complex problems.';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  // Keeps SnackBars inside this tab so the FAB moves out of their way
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();

  // Created outside build() so rebuilds don't request the data again
  late Future<Either<Failure, User>> _userFuture;

  bool _isFollowing = false;

  // Null until the user saves changes
  ProfileDetails? _editedDetails;

  @override
  void initState() {
    super.initState();
    _userFuture = getIt<GetUserUseCase>()();
  }

  void _retry() {
    setState(() {
      _userFuture = getIt<GetUserUseCase>()();
    });
  }

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
    });
  }

  Future<void> _editProfile(ProfileDetails current) async {
    final result = await Navigator.of(context).push<ProfileDetails>(
      MaterialPageRoute(
        builder: (_) => EditProfileView(initialDetails: current),
      ),
    );

    if (result == null || !mounted) return;

    setState(() {
      _editedDetails = result;
    });

    _showMessage('Profile updated');
  }

  void _showPreview(String action) {
    _showMessage('$action is a UI preview at this moment');
  }

  void _showMessage(String message) {
    _messengerKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldMessenger(
      key: _messengerKey,
      child: EitherFutureView<User>(
        future: _userFuture,
        onRetry: _retry,
        loadingView: const ProfileLoadingView(),
        builder: (context, user) {
          final details =
              _editedDetails ??
              (name: user.fullName, title: _defaultTitle, bio: _defaultBio);

          return Scaffold(
            body: ProfileContent(
              user: user,
              details: details,
              isFollowing: _isFollowing,
              onToggleFollow: _toggleFollow,
              onAction: _showPreview,
            ),
            floatingActionButton: ProfileFab(
              onPressed: () => _editProfile(details),
            ),
          );
        },
      ),
    );
  }
}
