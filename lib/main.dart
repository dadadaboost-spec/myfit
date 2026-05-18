import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/router.dart';
import 'app/theme.dart';
import 'core/db/isar_provider.dart';
import 'core/seed/seeder.dart';
import 'features/nutrition/deep_link_listener.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer();

  // Открываем БД и прогоняем сидер при первом запуске.
  final isar = await container.read(isarProvider.future);
  await Seeder(isar).runIfNeeded();

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const MyFitApp(),
    ),
  );
}

class MyFitApp extends ConsumerWidget {
  const MyFitApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return DeepLinkListener(
      navigatorKey: router.routerDelegate.navigatorKey,
      child: MaterialApp.router(
        title: 'Мой Фитнес',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: ThemeMode.system,
        locale: const Locale('ru'),
        supportedLocales: const [Locale('ru'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        routerConfig: router,
      ),
    );
  }
}
