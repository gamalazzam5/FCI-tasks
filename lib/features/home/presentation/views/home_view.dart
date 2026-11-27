import 'package:flutter/material.dart';

import '../../../about/presentation/views/about_view.dart';
import '../../../gallery/presentation/views/gallery_view.dart';
import '../../../profile/presentation/views/profile_view.dart';
import '../../../settings/presentation/views/settings_view.dart';
import '../widgets/home_bottom_navigation.dart';
import '../widgets/home_drawer.dart';
import '../widgets/home_tab.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // Current selected tab
  HomeTab _selectedTab = HomeTab.profile;

  // Change selected tab
  void _selectTab(HomeTab tab) {
    if (_selectedTab == tab) return;

    setState(() {
      _selectedTab = tab;
    });
  }

  void _openAbout() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const AboutView()));
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to log out?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);

    // The app has no authentication, so logging out starts a fresh session.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const HomeView()),
      (_) => false,
    );

    messenger.showSnackBar(const SnackBar(content: Text('Logged out')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_selectedTab.title)),

      drawer: HomeDrawer(
        selectedTab: _selectedTab,
        onSelected: _selectTab,
        onAbout: _openAbout,
        onLogout: _confirmLogout,
      ),

      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _selectedTab.index,
          children: const [ProfileView(), GalleryView(), SettingsView()],
        ),
      ),

      bottomNavigationBar: HomeBottomNavigation(
        currentTab: _selectedTab,
        onTabSelected: _selectTab,
      ),
    );
  }
}
