import 'package:daymark/core/theme/app_styles.dart';
import 'package:daymark/core/theme/app_theme.dart';
import 'package:daymark/core/theme/theme_presets.dart';
import 'package:daymark/core/theme/ui_style.dart';
import 'package:daymark/features/daily/domain/daily_activity.dart';
import 'package:daymark/features/daily/domain/daily_schedule.dart';
import 'package:daymark/features/daily/presentation/widgets/daily_activity_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('wraps reminder metadata on narrow screens', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    var deleteTapped = false;
    var completedTapped = false;
    final activity = DailyActivity(
      id: 1,
      name: 'A very long activity name that stays readable',
      schedule: const DailySchedule.specific(hour: 8, minute: 30),
      notificationsEnabled: true,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(320, 640)),
        child: MaterialApp(
          theme: buildAppTheme(
            style: AppStyle.soft,
            palette: AppPalette.sage,
            uiStyle: UiStyle.retro,
          ),
          home: Scaffold(
            body: DailyActivityCard(
              activity: activity,
              completed: false,
              onTap: () {},
              onCompleted: () => completedTapped = true,
              onEdit: () {},
              onDelete: () => deleteTapped = true,
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('retro-daily-activity')), findsOneWidget);
    expect(
      tester.widget<Checkbox>(find.byType(Checkbox)).shape,
      isA<RoundedRectangleBorder>(),
    );
    await tester.tap(find.byType(Checkbox));
    expect(completedTapped, isTrue);
    expect(
      find.text('A very long activity name that stays readable'),
      findsOneWidget,
    );
    expect(find.byType(DailyReminderIndicator), findsOneWidget);
    await tester.tap(find.byIcon(Icons.delete_outline));
    expect(deleteTapped, isTrue);
  });
}
