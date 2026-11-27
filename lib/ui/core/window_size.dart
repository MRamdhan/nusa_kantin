import 'package:flutter/widgets.dart';

enum WindowSize { compact, medium, expanded }

/// Menentukan kelas ukuran jendela dari lebar layar.
/// compact < 600, medium 600-839, expanded >= 840.
WindowSize windowSizeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) return WindowSize.compact;
  if (width < 840) return WindowSize.medium;
  return WindowSize.expanded;
}