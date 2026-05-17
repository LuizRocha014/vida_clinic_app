import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:patient_module/config/database/patient_database.dart';
import 'package:vida_clinic_app/config/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await openPatientModuleDatabaseAndInitDi();

  runApp(const MyApp());
}

ThemeData _buildSoftTheme() {
  const surface = Color(0xFFF5F6F4);
  const surfaceContainer = Color(0xFFECEBE8);
  const onSurface = Color(0xFF3F4240);
  const muted = Color(0xFF7A807B);
  const primaryMuted = Color(0xFF6D8F82);

  final scheme = ColorScheme.light(
    primary: primaryMuted,
    onPrimary: const Color(0xFFFBFCFA),
    primaryContainer: const Color(0xFFDEE8E3),
    onPrimaryContainer: const Color(0xFF2D3F38),
    secondary: const Color(0xFF8B9A93),
    onSecondary: const Color(0xFFFBFCFA),
    surface: surface,
    onSurface: onSurface,
    onSurfaceVariant: muted,
    surfaceContainerHighest: surfaceContainer,
    surfaceContainerLow: const Color(0xFFFAFAF8),
    outline: const Color(0xFFE0DFDC),
    outlineVariant: const Color(0xFFEEEDEA),
    shadow: const Color(0x1A2C2C2C),
  );

  final textTheme =
      Typography.material2021(platform: TargetPlatform.android)
          .black
          .apply(
            fontFamilyFallback: const ['Segoe UI', 'Roboto', 'sans-serif'],
          );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: surface,
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: surface,
      foregroundColor: onSurface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
        color: onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: scheme.surfaceContainerLow,
    ),
    dividerTheme: const DividerThemeData(
      thickness: 0.5,
      space: 0,
      color: Color(0xFFE8E7E5),
    ),
    textTheme: textTheme.copyWith(
      titleLarge:
          textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w500, letterSpacing: 0.02),
      bodyMedium: textTheme.bodyMedium?.copyWith(height: 1.45),
    ),
    splashFactory: InkRipple.splashFactory,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'VidaClinic',
      debugShowCheckedModeBanner: false,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [
        Locale('pt', 'BR'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/',
      getPages: AppRoutes.routes,
      theme: _buildSoftTheme(),
      builder: (context, widget) => widget ?? const SizedBox.shrink(),
    );
  }
}
