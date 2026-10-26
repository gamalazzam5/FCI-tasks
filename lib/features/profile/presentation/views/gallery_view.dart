
import 'package:flutter/material.dart';

import '../widgets/common/placeholder_page.dart';

class GalleryView extends StatelessWidget {
  const GalleryView({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderPage(
      icon: Icons.photo_library_outlined,
      title: 'No photos yet',
      description: 'Your gallery will appear here.',
    );
  }
}
