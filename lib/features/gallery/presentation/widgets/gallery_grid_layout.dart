import 'package:flutter/material.dart';

/// Shared by the gallery and its loading skeleton so the two stay aligned.
const galleryGridPadding = EdgeInsets.all(4);

const galleryGridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 3,
  crossAxisSpacing: 4,
  mainAxisSpacing: 4,
);
