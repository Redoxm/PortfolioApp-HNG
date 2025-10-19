import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';

class ThemeSwitch extends ConsumerWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeNotifierProvider);
    final notifier = ref.read(themeNotifierProvider.notifier);

    return IconButton(
      tooltip: mode == ThemeMode.dark ? 'Switch to light' : 'Switch to dark',
      icon: Icon(mode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => notifier.toggle(),
    );
  }
}
