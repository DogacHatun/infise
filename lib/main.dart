import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:infise_apps/screens/home_screen/components/notifications_page.dart';
import 'package:infise_apps/screens/splash_screen/splash_screen.dart';
import 'package:infise_apps/services/firebase_services/firebase_options.dart';
import 'package:infise_apps/services/notification_services.dart';
import 'package:infise_apps/utils/constants/theme/dark_theme.dart';
import 'package:infise_apps/utils/constants/theme/light_theme.dart';
import 'package:infise_apps/utils/constants/theme/theme_provider.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:provider/provider.dart' as pv;

final navigatorKey = GlobalKey<NavigatorState>();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService().initNotifications();
  setupLocator();

  runApp(
    EasyLocalization(
      startLocale: const Locale('tr', 'TR'),
      supportedLocales: const [
        Locale('en', 'US'),
        Locale('tr', 'TR'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale("en", "US"),
      saveLocale: true,
      child: ProviderScope(
        child: pv.MultiProvider(
          providers: [
            pv.ChangeNotifierProvider(create: (context) => MarketsViewModel()),
            pv.ChangeNotifierProvider(create: (context) => UserViewModel()),
            pv.ChangeNotifierProvider(create: (context) => ThemeProvider()),
          ],
          child: const InfiseApp(),
        ),
      ),
    ),
  );
}

class InfiseApp extends HookConsumerWidget {
  const InfiseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeProvider = ref.watch(appThemeStateNotifier);
    themeProvider.initialize();
    return MaterialApp(
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      debugShowCheckedModeBanner: false,
      locale: context.locale,
      navigatorKey: navigatorKey,
      theme: darkTheme,
      darkTheme: lightTheme,
      themeMode: themeProvider.themeMode,
      home: pv.MultiProvider(
        providers: [
          pv.ChangeNotifierProvider(create: (context) => UserViewModel()),
          pv.ChangeNotifierProvider(create: (context) => MarketsViewModel()),
        ],
        child: const SplashScreen(),
      ),
      routes: {'/notification_screen': (context) => const NotificationsPage()},
    );
  }
}
