import 'package:daymark/core/theme/retro_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:daymark/core/theme/app_styles.dart';
import 'package:daymark/core/theme/app_theme.dart';
import 'package:daymark/core/theme/theme_presets.dart';
import 'package:daymark/core/theme/ui_style.dart';

void main() {
  testWidgets('Retro date range fits the Spanish header on a phone', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(393, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('es'),
        supportedLocales: const [Locale('es')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: buildAppTheme(
          style: AppStyle.soft,
          palette: AppPalette.sage,
          uiStyle: UiStyle.retro,
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showDateRangePicker(
                context: context,
                firstDate: DateTime(2024),
                lastDate: DateTime(2030),
                currentDate: DateTime(2026, 11, 28),
                builder: buildDateRangePickerTheme,
              ),
              child: const Text('Abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Fecha de inicio'), findsOneWidget);
    expect(tester.takeException(), isNull);
    final context = tester.element(find.text('Fecha de inicio'));
    expect(
      Theme.of(context).datePickerTheme.dayShape?.resolve({}),
      isA<RoundedRectangleBorder>(),
    );
    expect(Theme.of(context).textTheme.bodyMedium?.fontFamily, retroFontFamily);
  });
  test('defines exactly three styles and six palettes', () {
    expect(AppStyle.values, hasLength(3));
    expect(AppPalette.values, hasLength(6));
    expect(appStyles.keys, containsAll(AppStyle.values));
    expect(appPalettes.keys, containsAll(AppPalette.values));
  });

  test('composes all 36 combinations with the selected palette', () {
    expect(UiStyle.values, hasLength(2));
    for (final uiStyle in UiStyle.values) {
      for (final style in AppStyle.values) {
        for (final palette in AppPalette.values) {
          final theme = buildAppTheme(
            style: style,
            palette: palette,
            uiStyle: uiStyle,
          );
          expect(theme.colorScheme.primary, paletteTokens(palette).primary);
          expect(theme.cardTheme.shape, isA<OutlinedBorder>());
        }
      }
    }
  });

  test('resolves each persisted interface style and falls back to Classic', () {
    for (final uiStyle in UiStyle.values) {
      expect(UiStyle.parse(uiStyle.name), uiStyle);
    }
    expect(UiStyle.parse(null), UiStyle.classic);
    expect(UiStyle.parse('unknown'), UiStyle.classic);
  });

  test('each interface style has its own heading typography', () {
    final families = {
      for (final uiStyle in UiStyle.values)
        buildAppTheme(
          style: AppStyle.soft,
          palette: AppPalette.sage,
          uiStyle: uiStyle,
        ).textTheme.headlineMedium?.fontFamily,
    };
    expect(families, hasLength(2));
  });

  test('styles provide distinct centralized heading typography', () {
    final soft = styleTokens(AppStyle.soft);
    final playful = styleTokens(AppStyle.playful);
    final minimal = styleTokens(AppStyle.minimal);

    expect(soft.headingFontFamily, isNot(playful.headingFontFamily));
    expect(playful.headingFontFamily, isNot(minimal.headingFontFamily));
    expect(soft.cardRadius, isNot(minimal.cardRadius));
    expect(playful.spacing, isNot(minimal.spacing));
  });
}
