import 'package:material_ui/material_ui.dart';

import 'app_styles.dart';
import 'theme_presets.dart';
import 'ui_style.dart';
import 'retro_widgets.dart';

ThemeData buildAppTheme({
  required AppStyle style,
  required AppPalette palette,
  UiStyle uiStyle = UiStyle.classic,
}) {
  final colors = paletteTokens(palette);
  final retro = uiStyle == UiStyle.retro;
  final styleTokensValue = styleTokens(retro ? AppStyle.minimal : style);
  final scheme = ColorScheme.light(
    primary: colors.primary,
    onPrimary: colors.onPrimary,
    secondary: colors.secondary,
    onSecondary: colors.textPrimary,
    surface: colors.surface,
    onSurface: colors.textPrimary,
    error: const Color(0xffb3261e),
    onError: Colors.white,
  );
  final base = ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: colors.background,
    useMaterial3: true,
  );
  final textTheme = base.textTheme.apply(
    bodyColor: colors.textPrimary,
    displayColor: colors.textPrimary,
    fontFamily: styleTokensValue.fontFamily,
    fontFamilyFallback: styleTokensValue.fontFamilyFallback,
  );
  final headingFamily = retro
      ? retroFontFamily
      : styleTokensValue.headingFontFamily;
  final cardRadius = retro ? 0.0 : styleTokensValue.cardRadius;
  final controlRadius = retro ? 0.0 : styleTokensValue.controlRadius;
  final borderWidth = retro ? 2.0 : 1.0;
  final elevation = retro ? 0.0 : styleTokensValue.elevation;
  final border = BorderSide(color: colors.border, width: borderWidth);
  final shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(cardRadius),
    side: border,
  );
  final headingStyle = TextStyle(
    fontFamily: headingFamily,
    fontFamilyFallback: styleTokensValue.fontFamilyFallback,
    fontWeight: retro ? FontWeight.normal : styleTokensValue.headingWeight,
    letterSpacing: retro ? 0 : styleTokensValue.letterSpacing,
  );

  return base.copyWith(
    textTheme: textTheme.copyWith(
      displayLarge: textTheme.displayLarge?.merge(headingStyle),
      displayMedium: textTheme.displayMedium?.merge(headingStyle),
      displaySmall: textTheme.displaySmall?.merge(headingStyle),
      headlineLarge: textTheme.headlineLarge?.merge(headingStyle),
      headlineMedium: textTheme.headlineMedium?.merge(headingStyle),
      headlineSmall: textTheme.headlineSmall?.merge(headingStyle),
      titleLarge: textTheme.titleLarge?.merge(headingStyle),
      titleMedium: textTheme.titleMedium?.merge(headingStyle),
    ),
    dialogTheme: uiStyle == UiStyle.classic
        ? null
        : DialogThemeData(shape: shape),
    checkboxTheme: uiStyle == UiStyle.classic
        ? null
        : CheckboxThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(controlRadius / 2),
            ),
          ),
    datePickerTheme: retro
        ? DatePickerThemeData(
            backgroundColor: scheme.surface,
            shape: shape,
            headerBackgroundColor: colors.accent,
            headerForegroundColor: scheme.onSurface,
            headerHeadlineStyle: const TextStyle(
              fontFamily: retroFontFamily,
              fontSize: 13,
            ),
            dayStyle: const TextStyle(
              fontFamily: retroFontFamily,
              fontSize: 10,
            ),
            weekdayStyle: const TextStyle(
              fontFamily: retroFontFamily,
              fontSize: 9,
            ),
            dayShape: WidgetStatePropertyAll(
              RoundedRectangleBorder(side: BorderSide(color: colors.border)),
            ),
            yearShape: const WidgetStatePropertyAll(RoundedRectangleBorder()),
            todayBorder: BorderSide(color: scheme.primary, width: 2),
            rangePickerBackgroundColor: colors.background,
            rangePickerHeaderBackgroundColor: colors.accent,
            rangePickerHeaderForegroundColor: scheme.onSurface,
            rangePickerShape: shape,
            rangePickerHeaderHeadlineStyle: const TextStyle(fontSize: 12),
            rangeSelectionBackgroundColor: colors.accent,
            dividerColor: colors.border,
          )
        : null,
    cardTheme: CardThemeData(
      color: colors.surface,
      margin: EdgeInsets.only(bottom: styleTokensValue.spacing / 2),
      shape: shape,
      elevation: elevation,
    ),
    chipTheme: retro
        ? ChipThemeData(
            shape: shape,
            selectedColor: colors.accent,
            side: border,
          )
        : null,
    floatingActionButtonTheme: retro
        ? FloatingActionButtonThemeData(
            shape: shape,
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
          )
        : null,
    appBarTheme: AppBarTheme(
      titleTextStyle: retro
          ? TextStyle(
              fontFamily: retroFontFamily,
              color: scheme.onSurface,
              fontSize: 15,
            )
          : null,
      shape: retro
          ? Border(bottom: BorderSide(color: scheme.primary, width: 3))
          : null,

      backgroundColor: colors.background,
      foregroundColor: colors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,
      labelStyle: TextStyle(color: colors.textSecondary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(controlRadius),
        borderSide: border,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(controlRadius),
        borderSide: border,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(controlRadius),
        borderSide: BorderSide(color: colors.primary, width: 2),
      ),
    ),
    outlinedButtonTheme: retro
        ? OutlinedButtonThemeData(
            style: OutlinedButton.styleFrom(shape: shape, side: border),
          )
        : null,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        minimumSize: const Size(48, 48),
        elevation: retro ? 4 : null,
        shadowColor: retro ? scheme.onSurface : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            uiStyle == UiStyle.classic
                ? styleTokensValue.buttonRadius
                : controlRadius,
          ),
          side: uiStyle == UiStyle.retro ? border : BorderSide.none,
        ),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.surface,
      indicatorColor: colors.accent,
      indicatorShape: uiStyle == UiStyle.classic
          ? null
          : RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(controlRadius),
              side: border,
            ),
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(color: colors.textPrimary, fontSize: retro ? 10 : null),
      ),
    ),
    dividerTheme: DividerThemeData(color: colors.divider),
  );
}
