import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lgp_field/core/router/app_router.dart';
import 'package:lgp_field/core/theme/app_theme.dart';
import 'package:lgp_field/core/theme/theme_provider.dart';

class FieldForceApp extends ConsumerWidget {
  const FieldForceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp.router(
      title: 'FieldForce',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
