import 'package:material_ui/material_ui.dart';

abstract final class AupaColors {
  static const ground = Color(0xFFF1F4FA);
  static const ink = Color(0xFF131A2E);
  static const muted = Color(0xFF4B5670);
  static const cobalt = Color(0xFF2746D8);
  static const cobaltDeep = Color(0xFF1B33A6);
  static const onCobalt = Color(0xFFDCE3FF);
  static const sun = Color(0xFFFFC83D);
  static const soft = Color(0xFFE3E9FD);
  static const aside = Color(0xFFDDE4FB);
  static const line = Color(0xFFE3E8F2);
  static const outline = Color(0xFF8995B0);
  static const sitting = Color(0xFF9DB0F3);
  static const deskPart = Color(0xFFA9B8F7);
  static const night = Color(0xFF101735);
}

const headingFamily = 'Bricolage Grotesque';

/// Button and canvas styles do not inherit the family from the theme, so they
/// have to name it.
const bodyFamily = 'Instrument Sans';

TextStyle heading(double size, {Color color = AupaColors.ink}) => TextStyle(
  fontFamily: headingFamily,
  fontSize: size,
  height: 1.08,
  fontWeight: FontWeight.w700,
  letterSpacing: size >= 32 ? -0.02 * size : -0.2,
  color: color,
);

ThemeData aupaTheme() {
  const shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(11)),
  );
  const label = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );
  const size = Size(0, 44);
  const padding = EdgeInsets.symmetric(horizontal: 18);
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AupaColors.cobalt,
        primary: AupaColors.cobalt,
        surface: Colors.white,
      ).copyWith(
        onSurface: AupaColors.ink,
        onSurfaceVariant: AupaColors.muted,
        outline: AupaColors.outline,
      );
  const inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(10)),
    borderSide: BorderSide(color: AupaColors.outline),
  );
  return ThemeData(
    fontFamily: bodyFamily,
    colorScheme: scheme,
    scaffoldBackgroundColor: AupaColors.ground,
    splashFactory: NoSplash.splashFactory,
    visualDensity: VisualDensity.standard,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontSize: 16, height: 1.4, letterSpacing: 0),
      bodyMedium: TextStyle(fontSize: 15, height: 1.4, letterSpacing: 0),
      bodySmall: TextStyle(fontSize: 13, height: 1.4, letterSpacing: 0),
    ).apply(bodyColor: AupaColors.ink, displayColor: AupaColors.ink),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: size,
        padding: padding,
        shape: shape,
        textStyle: label,
        elevation: 0,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: size,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        shape: shape,
        textStyle: label,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: size,
        padding: padding,
        shape: shape,
        textStyle: label,
        foregroundColor: AupaColors.ink,
        side: const BorderSide(color: Color(0xFFC3CBDD)),
      ),
    ),
    inputDecorationTheme: const InputDecorationThemeData(
      border: inputBorder,
      enabledBorder: inputBorder,
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    ),
  );
}

/// Yellow, for the one thing to do next.
final sunButton = FilledButton.styleFrom(
  backgroundColor: AupaColors.sun,
  foregroundColor: AupaColors.ink,
);

/// Pale blue, for everything else.
final softButton = FilledButton.styleFrom(
  backgroundColor: AupaColors.soft,
  foregroundColor: AupaColors.cobaltDeep,
);
