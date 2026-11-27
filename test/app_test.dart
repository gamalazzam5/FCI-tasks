import 'dart:async';

import 'package:fci_tasks/core/di/injection.dart';
import 'package:fci_tasks/core/widgets/shimmer/shimmer.dart';
import 'package:fci_tasks/features/gallery/presentation/widgets/gallery_loading_view.dart';
import 'package:fci_tasks/features/gallery/presentation/views/image_viewer_view.dart';
import 'package:fci_tasks/features/profile/presentation/widgets/loading/posts_loading_view.dart';
import 'package:fci_tasks/features/profile/presentation/widgets/loading/profile_loading_view.dart';
import 'package:fci_tasks/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'helpers/fake_api.dart';

Future<void> pumpApp(WidgetTester tester, {http.Client? client}) async {
  setupDependencies(client: client ?? successClient());
  await tester.pumpWidget(const ProfileApp());
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> openDrawerItem(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
  await tester.tap(
    find.descendant(of: find.byType(Drawer), matching: find.text(label)),
  );
  await tester.pumpAndSettle();
}

void main() {
  tearDown(getIt.reset);

  testWidgets('shows a skeleton, then the user and posts from the API', (
    tester,
  ) async {
    setupDependencies(client: successClient());
    await tester.pumpWidget(const ProfileApp());

    expect(find.byType(ProfileLoadingView), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Emily Johnson'), findsOneWidget);
    expect(find.text('emily@example.com'), findsOneWidget);
    expect(find.text('First post'), findsOneWidget);
    expect(
      tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity).first),
      isA<AnimatedOpacity>().having((w) => w.opacity, 'opacity', 1),
    );
  });

  testWidgets('shows shimmer skeletons until each request finishes', (
    tester,
  ) async {
    final user = Completer<void>();
    final posts = Completer<void>();
    final gallery = Completer<void>();
    setupDependencies(
      client: MockClient((request) async {
        await switch (request.url.path) {
          '/users/1' => user.future,
          '/users/1/posts' => posts.future,
          _ => gallery.future,
        };
        return successResponse(request);
      }),
    );
    // pumpAndSettle can't be used while a shimmer is repeating
    await tester.pumpWidget(const ProfileApp());

    expect(find.byType(ProfileLoadingView), findsOneWidget);
    expect(
      find.byType(CircularProgressIndicator, skipOffstage: false),
      findsNothing,
    );
    expect(
      find.byType(GalleryLoadingView, skipOffstage: false),
      findsOneWidget,
    );

    user.complete();
    await tester.pump();
    await tester.pump();

    expect(find.byType(ProfileLoadingView), findsNothing);
    expect(find.byType(PostsLoadingView, skipOffstage: false), findsOneWidget);

    posts.complete();
    gallery.complete();
    await tester.pumpAndSettle();

    expect(find.byType(Shimmer, skipOffstage: false), findsNothing);
  });

  testWidgets('shows an error and loads the profile after Retry', (
    tester,
  ) async {
    var userRequests = 0;
    await pumpApp(
      tester,
      client: MockClient((request) async {
        if (request.url.path == '/users/1' && userRequests++ == 0) {
          return jsonResponse(null, 500);
        }
        return successResponse(request);
      }),
    );

    expect(find.textContaining('(500)'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Emily Johnson'), findsOneWidget);
  });

  testWidgets('Follow toggles the label and the followers count', (
    tester,
  ) async {
    await pumpApp(tester);

    await tapVisible(tester, find.widgetWithText(ElevatedButton, 'Follow'));

    expect(find.widgetWithText(ElevatedButton, 'Following'), findsOneWidget);
    expect(find.text('351'), findsOneWidget);

    await tapVisible(tester, find.widgetWithText(ElevatedButton, 'Following'));

    expect(find.widgetWithText(ElevatedButton, 'Follow'), findsOneWidget);
    expect(find.text('350'), findsOneWidget);
  });

  testWidgets('Edit Profile rejects an empty name and title', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), '  ');
    await tester.enterText(find.byType(TextFormField).at(1), '');
    await tapVisible(tester, find.text('Save'));

    expect(find.text("Name can't be empty"), findsOneWidget);
    expect(find.text("Title can't be empty"), findsOneWidget);
    expect(find.text('Edit Profile'), findsOneWidget);
  });

  testWidgets('saving returns the new data and shows a SnackBar', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'New Name');
    await tester.enterText(find.byType(TextFormField).at(1), 'New Title');
    await tester.enterText(find.byType(TextFormField).at(2), 'New bio');
    await tapVisible(tester, find.text('Save'));

    expect(find.text('New Name'), findsOneWidget);
    expect(find.text('New Title'), findsOneWidget);
    expect(find.text('New bio'), findsOneWidget);
    expect(find.text('Profile updated'), findsOneWidget);
  });

  testWidgets('tapping About Me expands and collapses it', (tester) async {
    await pumpApp(tester);
    final bio = find.textContaining('Passionate Flutter developer');

    expect(tester.widget<Text>(bio).maxLines, 2);

    await tapVisible(tester, find.text('About Me'));
    expect(tester.widget<Text>(bio).maxLines, isNull);

    await tapVisible(tester, find.text('About Me'));
    expect(tester.widget<Text>(bio).maxLines, 2);
  });

  testWidgets('a gallery image opens in a new screen with a Hero', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();

    final grid = tester.widget<GridView>(find.byType(GridView));
    expect(
      (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
          .crossAxisCount,
      3,
    );

    await tester.tap(find.byKey(const ValueKey('10')));
    await tester.pumpAndSettle();

    expect(find.byType(ImageViewerView), findsOneWidget);
    expect(find.text('Photo by Paul'), findsOneWidget);
    expect(tester.widget<Hero>(find.byType(Hero)).tag, 'gallery-image-10');
  });

  testWidgets('drawer items open their pages', (tester) async {
    await pumpApp(tester);

    await openDrawerItem(tester, 'Settings');
    expect(find.text('Profile preferences will appear here.'), findsOneWidget);

    await openDrawerItem(tester, 'About');
    expect(
      find.text('A personal profile card built with Flutter.'),
      findsOneWidget,
    );
  });

  testWidgets('cancelling Logout keeps the current session', (tester) async {
    await pumpApp(tester);
    await tapVisible(tester, find.widgetWithText(ElevatedButton, 'Follow'));

    await openDrawerItem(tester, 'Logout');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.text('351'), findsOneWidget);
  });

  testWidgets('confirming Logout starts a fresh session', (tester) async {
    await pumpApp(tester);
    await tapVisible(tester, find.widgetWithText(ElevatedButton, 'Follow'));

    await openDrawerItem(tester, 'Logout');
    await tester.tap(find.widgetWithText(TextButton, 'Logout'));
    await tester.pumpAndSettle();

    expect(find.text('350'), findsOneWidget);
    expect(find.text('Logged out'), findsOneWidget);
  });
}
