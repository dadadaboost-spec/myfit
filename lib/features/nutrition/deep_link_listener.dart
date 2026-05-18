import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/services/recipe_sharing_service.dart';

/// Слушает входящие myfit:// URI и показывает превью-диалог импорта.
class DeepLinkListener extends ConsumerStatefulWidget {
  const DeepLinkListener({super.key, required this.child, required this.navigatorKey});
  final Widget child;
  final GlobalKey<NavigatorState> navigatorKey;

  @override
  ConsumerState<DeepLinkListener> createState() => _DeepLinkListenerState();
}

class _DeepLinkListenerState extends ConsumerState<DeepLinkListener> {
  late final AppLinks _appLinks;
  StreamSubscription<Uri>? _sub;

  @override
  void initState() {
    super.initState();
    _appLinks = AppLinks();
    _sub = _appLinks.uriLinkStream.listen(_handle);
    // Холодный старт по ссылке
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) _handle(uri);
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _handle(Uri uri) async {
    final svc = await ref.read(recipeSharingServiceProvider.future);
    final payload = await svc.tryDecodeUri(uri);
    if (payload == null) return;
    if (!mounted) return;
    final ctx = widget.navigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return;
    final import = await showDialog<bool>(
      context: ctx,
      builder: (c) => AlertDialog(
        title: const Text('Импортировать рецепт?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(payload.recipe.name, style: Theme.of(c).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              '${payload.recipe.ingredients.length} ингредиентов · ${payload.recipe.steps.length} шагов',
              style: Theme.of(c).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(c).pop(false), child: const Text('Отмена')),
          FilledButton(onPressed: () => Navigator.of(c).pop(true), child: const Text('Импорт')),
        ],
      ),
    );
    if (import == true) {
      await svc.importPayload(payload);
      final newCtx = widget.navigatorKey.currentContext;
      if (newCtx != null && newCtx.mounted) {
        newCtx.push('/recipe/${payload.recipe.externalId}');
      }
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
