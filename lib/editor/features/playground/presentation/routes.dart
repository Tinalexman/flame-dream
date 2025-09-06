import 'package:dream/editor/core/extensions/string.dart';
import 'package:dream/editor/core/functions/transitions.dart';
import 'package:dream/editor/core/navigation/pages.dart';
import 'package:dream/editor/features/playground/presentation/pages/playground.dart';
import 'package:go_router/go_router.dart';

final List<GoRoute> editorRoutes = [
  GoRoute(
    path: Pages.editor.path,
    name: Pages.editor,
    pageBuilder: (_, __) => CustomTransitionPage(
      child: const Playground(),
      transitionDuration: const Duration(milliseconds: 500),
      reverseTransitionDuration: const Duration(milliseconds: 500),
      transitionsBuilder: navigationSlideTransition,
    ),
  ),
];
