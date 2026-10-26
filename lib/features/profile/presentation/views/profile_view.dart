
import 'package:flutter/material.dart';

import '../widgets/common/profile_tab.dart';
import '../widgets/layout/profile_bottom_navigation.dart';
import '../widgets/layout/profile_drawer.dart';
import '../widgets/layout/profile_fab.dart';
import '../widgets/profile_content.dart';

import 'gallery_view.dart';
import 'settings_view.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  // Current selected tab
  ProfileTab _selectedTab = ProfileTab.profile;

  // Change selected tab
  void _selectTab(ProfileTab tab) {
    if (_selectedTab == tab) return;

    setState(() {
      _selectedTab = tab;
    });
  }

  // Show preview message
  void  _showPreview(String action) {
    final messenger = ScaffoldMessenger.of(context);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '$action is a UI preview at this moment',
          ),
        ),
      );
  }

  void _showAbout() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('My Profile'),
          content: const Text(
            'A personal profile card built with Flutter.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
  String get _title {
    switch (_selectedTab) {
      case ProfileTab.profile:
        return 'My Profile';

      case ProfileTab.gallery:
        return 'Gallery';

      case ProfileTab.settings:
        return 'Settings';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
      ),

      drawer: ProfileDrawer(
        selectedTab: _selectedTab,
        onSelected: _selectTab,
        onAbout: _showAbout,
      ),

      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _selectedTab.index,
          children: [
            ProfileContent(
              onAction: _showPreview,
            ),
            const GalleryView(),

            // Settings Screen
            const SettingsView(),
          ],
        ),
      ),

      floatingActionButton:
      _selectedTab == ProfileTab.profile
          ? ProfileFab(
        onPressed: () {
          _showPreview('Edit profile');
        },
      )
          : null,

      bottomNavigationBar: ProfileBottomNavigation(
        currentTab: _selectedTab,
        onTabSelected: _selectTab,
      ),
    );
  }
}
