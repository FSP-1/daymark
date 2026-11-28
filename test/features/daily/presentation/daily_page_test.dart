import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:daymark/app/app.dart';
import 'package:daymark/core/theme/ui_style.dart';
import 'package:daymark/features/settings/data/theme_preferences_repository.dart';
import 'package:daymark/features/sticky_notes/data/local/app_database.dart';

void main() {
  testWidgets('opens Daily and exposes the empty state', (tester) async {
    final database = AppDatabase.test();
    await tester.binding.setSurfaceSize(const Size(393, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.runAsync(
      () => ThemePreferencesRepository(database).saveUiStyle(UiStyle.retro),
    );
    await tester.pumpWidget(DaymarkApp(database: database));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    await tester.tap(find.widgetWithText(NavigationDestination, 'Daily'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('daily-title')), findsOneWidget);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('daily-retro-progress')), findsOneWidget);
    expect(find.text('Aún no hay actividades diarias'), findsOneWidget);
    expect(find.byKey(const Key('daily-add')), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    await database.close();
  });
}
