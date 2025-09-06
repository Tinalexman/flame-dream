import 'package:dream/editor/core/extensions/string.dart';
import 'package:dream/editor/core/navigation/pages.dart';
import 'package:dream/editor/core/ui/design_system.dart';
import 'package:dream/editor/features/playground/presentation/routes.dart';
import 'package:dream/editor/features/splash/presentation/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class Dream extends ConsumerStatefulWidget {
  static late GoRouter router;
  static late WidgetRef globalRef;

  const Dream({super.key});

  @override
  ConsumerState<Dream> createState() => _DreamState();
}

class _DreamState extends ConsumerState<Dream> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();

    Dream.globalRef = ref;

    setupNavigationRoutes();
  }

  void setupNavigationRoutes() {
    Dream.router = GoRouter(
      initialLocation: Pages.splash.path,
      routes: [...splashRoutes, ...editorRoutes],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Dream',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: AppDesignSystem.themeData,
      routerConfig: Dream.router,
    );
  }
}
