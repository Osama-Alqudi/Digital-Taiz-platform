// lib/app/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../core/app_state.dart';
import '../core/app_theme.dart';
import '../ui/screens.dart';

class TaizDigitalGatewayApp extends StatefulWidget {
  const TaizDigitalGatewayApp({super.key});

  @override
  State<TaizDigitalGatewayApp> createState() => _TaizDigitalGatewayAppState();
}

class _TaizDigitalGatewayAppState extends State<TaizDigitalGatewayApp> {
  @override
  void initState() {
    super.initState();
    // ربط الـ AppState بالـ Listener لإعادة بناء التطبيق عند تغيير الـ Dark Mode
    appState.addListener(_updateTheme);
  }

  @override
  void dispose() {
    appState.removeListener(_updateTheme);
    super.dispose();
  }

  void _updateTheme() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بوابة تعز الرقمية',
      debugShowCheckedModeBanner: false,
      
      // إعدادات اللغة العربية والاتجاه من اليمين إلى اليسار (RTL)
      locale: const Locale('ar', 'YE'),
      supportedLocales: const [Locale('ar', 'YE')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // إعدادات الثيم المرتبطة بـ app_state.dart
      themeMode: appState.themeMode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,

      // مسارات التنقل الأساسية
      initialRoute: Routes.welcome,
      routes: {
        Routes.welcome: (_) => const WelcomeScreen(),
        ...AppScreens.routes,
      },
    );
  }
}