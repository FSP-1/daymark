import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../localization/app_localizations.dart';
import 'drawing_stroke.dart';
import '../theme/retro_widgets.dart';

const _pixelCount = 48;

int _pixelIndex(double normalized) =>
    (normalized * _pixelCount).floor().clamp(0, _pixelCount - 1);

class DrawingCanvas extends StatefulWidget {
  const DrawingCanvas({
    required this.onChanged,
    this.initialStrokes = const [],
    this.resetVersion = 0,
    this.initialExpanded = false,
    this.fitAvailableHeight = false,
    super.key,
  });

  final List<DrawingStroke> initialStrokes;
  final ValueChanged<List<DrawingStroke>> onChanged;
  final int resetVersion;
  final bool initialExpanded;
  final bool fitAvailableHeight;

  @override
  State<DrawingCanvas> createState() => _DrawingCanvasState();
}

class DrawingPreview extends StatelessWidget {
  const DrawingPreview({
    required this.strokes,
    this.width = 64,
    this.height = 48,
    super.key,
  });

  final List<DrawingStroke> strokes;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(isRetroTheme(context) ? 0 : 12),
      child: DecoratedBox(
        decoration: const BoxDecoration(color: Color(0x66ffffff)),
        child: SizedBox(
          width: width,
          height: height,
          child: CustomPaint(painter: _DrawingPainter(strokes)),
        ),
      ),
    );
  }
}

class _DrawingCanvasState extends State<DrawingCanvas> {
  late List<DrawingStroke> _strokes;
  bool _eraseMode = false;
  late bool _expanded;
  double _brushWidth = 3;
  int _brushColor = 0xff4527a0;

  @override
  void initState() {
    super.initState();
    _strokes = [...widget.initialStrokes];
    _expanded = widget.initialExpanded;
  }

  @override
  void didUpdateWidget(covariant DrawingCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.resetVersion != widget.resetVersion) {
      setState(() => _strokes = []);
    }
  }

  DrawingPoint _normalizedPoint(Offset point, Size size) => DrawingPoint(
    (point.dx / size.width).clamp(0.0, 1.0),
    (point.dy / size.height).clamp(0.0, 1.0),
  );

  void _startStroke(Offset point, Size size, {required bool pixelated}) {
    setState(() {
      _strokes = [
        ..._strokes,
        DrawingStroke(
          [_normalizedPoint(point, size)],
          isErased: _eraseMode,
          color: _brushColor,
          width: _brushWidth,
          normalized: true,
          pixelated: pixelated,
        ),
      ];
    });
    widget.onChanged(_strokes);
  }

  void _extendStroke(Offset point, Size size) {
    if (_strokes.isEmpty) return;
    final current = _strokes.last;
    setState(() {
      _strokes = [
        ..._strokes.take(_strokes.length - 1),
        DrawingStroke(
          [...current.points, _normalizedPoint(point, size)],
          isErased: current.isErased,
          color: current.color,
          width: current.width,
          normalized: current.normalized,
          pixelated: current.pixelated,
        ),
      ];
    });
    widget.onChanged(_strokes);
  }

  void _clear() {
    setState(() => _strokes = []);
    widget.onChanged(_strokes);
  }

  void _undo() {
    setState(() => _strokes = _strokes.sublist(0, _strokes.length - 1));
    widget.onChanged(_strokes);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final retro = isRetroTheme(context);
    final surface = SizedBox(
      height: _expanded ? 300 : 56,
      child: _buildSurface(retro),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (!widget.fitAvailableHeight)
              Text(
                strings.notes('drawingOptional'),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            const Spacer(),
            IconButton(
              tooltip: _eraseMode
                  ? strings.notes('usePen')
                  : strings.notes('erase'),
              icon: Icon(_eraseMode ? Icons.edit : Icons.auto_fix_high),
              onPressed: () => setState(() => _eraseMode = !_eraseMode),
            ),
            if (widget.fitAvailableHeight)
              IconButton(
                tooltip: strings.notes('undoDrawing'),
                icon: const Icon(Icons.undo),
                onPressed: _strokes.isEmpty ? null : _undo,
              )
            else
              IconButton(
                tooltip: _expanded
                    ? 'Reduce drawing area'
                    : 'Expand drawing area',
                icon: Icon(
                  _expanded ? Icons.fullscreen_exit : Icons.fullscreen,
                ),
                onPressed: () => setState(() => _expanded = !_expanded),
              ),
            IconButton(
              tooltip: strings.notes('clearDrawing'),
              icon: const Icon(Icons.delete_outline),
              onPressed: _clear,
            ),
          ],
        ),
        Row(
          children: [
            Text(strings.notes('size')),
            Expanded(
              child: Slider(
                key: const Key('brush-size'),
                min: 1,
                max: 16,
                value: _brushWidth,
                onChanged: (value) => setState(() => _brushWidth = value),
              ),
            ),
            for (final color in const [
              0xff4527a0,
              0xff1565c0,
              0xff2e7d32,
              0xffd84315,
              0xff212121,
            ])
              GestureDetector(
                key: Key('brush-color-$color'),
                onTap: () => setState(() => _brushColor = color),
                child: Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(left: 6),
                  decoration: BoxDecoration(
                    color: Color(color),
                    shape: retro ? BoxShape.rectangle : BoxShape.circle,
                    border: Border.all(
                      color: _brushColor == color
                          ? Colors.white
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (widget.fitAvailableHeight) Flexible(child: surface) else surface,
      ],
    );
  }

  Widget _buildSurface(bool retro) => LayoutBuilder(
    builder: (context, constraints) {
      final size = Size(constraints.maxWidth, constraints.maxHeight);
      return ClipRRect(
        borderRadius: BorderRadius.circular(isRetroTheme(context) ? 0 : 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.55),
            border: Border.all(color: Colors.black12),
          ),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: retro
                ? (details) =>
                      _startStroke(details.localPosition, size, pixelated: true)
                : null,
            onPanStart: (details) =>
                _startStroke(details.localPosition, size, pixelated: retro),
            onPanUpdate: (details) =>
                _extendStroke(details.localPosition, size),
            child: CustomPaint(
              painter: _DrawingPainter(
                _strokes,
                gridColor: retro
                    ? Theme.of(context).colorScheme.outline
                          .withValues(alpha: 0.20)
                    : null,
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      );
    },
  );
}

class _DrawingPainter extends CustomPainter {
  const _DrawingPainter(this.strokes, {this.gridColor});

  final Color? gridColor;

  final List<DrawingStroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    if (gridColor case final color?) {
      final grid = Paint()..color = color;
      for (var index = 1; index < _pixelCount; index++) {
        final x = index * size.width / _pixelCount;
        final y = index * size.height / _pixelCount;
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
        canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
      }
    }
    canvas.clipRect(Offset.zero & size);
    final hasEraser = strokes.any(
      (stroke) => stroke.isErased && stroke.pixelated,
    );
    if (hasEraser) canvas.saveLayer(Offset.zero & size, Paint());
    for (final stroke in strokes) {
      if (stroke.pixelated) {
        _paintPixels(canvas, size, stroke);
        continue;
      }
      final paint = Paint()
        ..color = stroke.isErased ? Colors.white : Color(stroke.color)
        ..strokeWidth = stroke.isErased ? stroke.width * 4 : stroke.width
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      final path = Path();
      for (var index = 0; index < stroke.points.length; index++) {
        final point = stroke.points[index];
        final x = (stroke.normalized ? point.x * size.width : point.x).clamp(
          0.0,
          size.width,
        );
        final y = (stroke.normalized ? point.y * size.height : point.y).clamp(
          0.0,
          size.height,
        );
        if (index == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      canvas.drawPath(path, paint);
    }
    if (hasEraser) canvas.restore();
  }

  void _paintPixels(Canvas canvas, Size size, DrawingStroke stroke) {
    if (stroke.points.isEmpty) return;
    final cellWidth = size.width / _pixelCount;
    final cellHeight = size.height / _pixelCount;
    final brush = (stroke.width / 4).ceil().clamp(1, 4);
    final paint = Paint()
      ..color = Color(stroke.color)
      ..isAntiAlias = false
      ..blendMode = stroke.isErased ? BlendMode.clear : BlendMode.srcOver;

    void stamp(int x, int y) {
      canvas.drawRect(
        Rect.fromLTWH(
          (x - (brush - 1) ~/ 2) * cellWidth,
          (y - (brush - 1) ~/ 2) * cellHeight,
          brush * cellWidth,
          brush * cellHeight,
        ),
        paint,
      );
    }

    var x = _pixelIndex(stroke.points.first.x);
    var y = _pixelIndex(stroke.points.first.y);
    stamp(x, y);
    for (final point in stroke.points.skip(1)) {
      final nextX = _pixelIndex(point.x);
      final nextY = _pixelIndex(point.y);
      final dx = nextX - x;
      final dy = nextY - y;
      final steps = math.max(dx.abs(), dy.abs());
      for (var step = 1; step <= steps; step++) {
        stamp(x + (dx * step / steps).round(), y + (dy * step / steps).round());
      }
      x = nextX;
      y = nextY;
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter oldDelegate) =>
      oldDelegate.strokes != strokes || oldDelegate.gridColor != gridColor;
}
