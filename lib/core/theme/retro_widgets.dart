import 'package:material_ui/material_ui.dart';

const retroFontFamily = 'PressStart2P';

bool isRetroTheme(BuildContext context) =>
    Theme.of(context).textTheme.titleLarge?.fontFamily == retroFontFamily;

class RetroPanel extends StatelessWidget {
  const RetroPanel({required this.child, this.onTap, super.key});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 4, bottom: 4),
      child: DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: colors.primary, offset: const Offset(4, 4)),
          ],
        ),
        child: Material(
          color: Color.alphaBlend(
            colors.primary.withValues(alpha: 0.08),
            colors.surface,
          ),
          shape: RoundedRectangleBorder(
            side: BorderSide(color: colors.primary, width: 3),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: const EdgeInsets.all(14), child: child),
          ),
        ),
      ),
    );
  }
}

class RetroProgressMeter extends StatelessWidget {
  const RetroProgressMeter({required this.value, super.key});

  final double value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const segmentCount = 12;
    final litSegments = (value.clamp(0.0, 1.0) * segmentCount).ceil();
    return ExcludeSemantics(
      child: Row(
        spacing: 4,
        children: [
          for (var index = 0; index < segmentCount; index++)
            Expanded(
              child: ColoredBox(
                color: index < litSegments
                    ? colors.primary
                    : colors.surfaceContainerHighest,
                child: const SizedBox(height: 14),
              ),
            ),
        ],
      ),
    );
  }
}

Widget buildDateRangePickerTheme(BuildContext context, Widget? child) {
  if (!isRetroTheme(context)) return child!;
  final theme = Theme.of(context);
  return Theme(
    data: theme.copyWith(
      textTheme: theme.textTheme.copyWith(
        bodyMedium: theme.textTheme.bodyMedium?.copyWith(
          fontFamily: retroFontFamily,
          fontSize: 10,
          letterSpacing: 0,
        ),
      ),
    ),
    child: child!,
  );
}
