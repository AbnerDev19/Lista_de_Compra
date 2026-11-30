import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'apresentacao/rotas.dart';
import 'config/identidade.dart';

class AppCompras extends ConsumerWidget {
  const AppCompras({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: Identidade.nomeDoApp,
      debugShowCheckedModeBanner: false,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark),
      routerConfig: ref.watch(roteadorProvider),
    );
  }

  ThemeData _tema(Brightness brilho) {
    final claro = brilho == Brightness.light;
    final fundo = claro ? const Color(0xFFFBFAF7) : const Color(0xFF1B1C19);
    final cores =
        ColorScheme.fromSeed(
          seedColor: Identidade.corSemente,
          brightness: brilho,
          surface: fundo,
        ).copyWith(
          onSurface: claro ? const Color(0xFF242820) : const Color(0xFFF0EEE8),
          outlineVariant: claro
              ? const Color(0xFFE7E5DD)
              : const Color(0xFF42443D),
          surfaceContainerLow: claro ? Colors.white : const Color(0xFF232420),
        );
    return ThemeData(
      colorScheme: cores,
      fontFamily: "Roboto",
      scaffoldBackgroundColor: fundo,
      appBarTheme: AppBarTheme(
        backgroundColor: fundo,
        scrolledUnderElevation: 0,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontFamily: "Roboto",
          color: cores.onSurface,
          fontWeight: FontWeight.w700,
          fontSize: 21,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: cores.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: cores.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cores.surfaceContainerLow,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: cores.outlineVariant),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cores.primary,
        foregroundColor: cores.onPrimary,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        linearMinHeight: 5,
      ),
    );
  }
}
