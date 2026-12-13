import 'package:flutter/material.dart';

/// Legacy theme access. Prefer `Theme.of(context).colorScheme` in widgets.
@Deprecated('Use Theme.of(context).colorScheme instead.')
abstract final class AppColors {
  static ColorScheme of(BuildContext context) => Theme.of(context).colorScheme;
}
