import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/semantic_colors.dart';

/// Faint hearts and leaf sprigs at the screen edges, as on the mock-ups.
/// Purely decorative: no semantics, no hit testing, kept away from text.
class DecorBackground extends StatelessWidget {
  const DecorBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: ExcludeSemantics(
              child: CustomPaint(painter: _DecorPainter(dark: dark)),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _DecorPainter extends CustomPainter {
  const _DecorPainter({required this.dark});

  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final heart = Paint()
      ..color = AppPalette.rose.withValues(alpha: dark ? 0.10 : 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final leaf = Paint()
      ..color = AppPalette.accentGreen.withValues(alpha: dark ? 0.08 : 0.10);
    // Top-right hearts, bottom-left leaves; both stay in the margins.
    drawHeart(canvas, Offset(size.width - 14, 64), 11, heart);
    drawHeart(canvas, Offset(size.width - 6, 120), 7, heart);
    _sprig(canvas, Offset(-6, size.height - 140), leaf, flip: false);
    _sprig(
      canvas,
      Offset(size.width + 6, size.height * 0.55),
      leaf,
      flip: true,
    );
  }

  void _sprig(Canvas canvas, Offset base, Paint paint, {required bool flip}) {
    final dir = flip ? -1.0 : 1.0;
    for (var i = 0; i < 4; i++) {
      final c = base.translate(dir * (10 + i * 5), -i * 22.0);
      canvas
        ..save()
        ..translate(c.dx, c.dy)
        ..rotate(dir * (-0.7 + i * 0.12));
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 26, height: 11),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_DecorPainter old) => old.dark != dark;
}

/// Draws a heart of half-width [r] centred on [c].
void drawHeart(Canvas canvas, Offset c, double r, Paint paint) {
  final path = Path()
    ..moveTo(c.dx, c.dy + r * 0.9)
    ..cubicTo(
      c.dx - r * 1.6,
      c.dy - r * 0.2,
      c.dx - r * 0.7,
      c.dy - r * 1.3,
      c.dx,
      c.dy - r * 0.45,
    )
    ..cubicTo(
      c.dx + r * 0.7,
      c.dy - r * 1.3,
      c.dx + r * 1.6,
      c.dy - r * 0.2,
      c.dx,
      c.dy + r * 0.9,
    )
    ..close();
  canvas.drawPath(path, paint);
}

/// Pregnancy progress bar with a heart thumb (mock-up slide 2).
class HeartProgressBar extends StatelessWidget {
  const HeartProgressBar({
    super.key,
    required this.value,
    required this.semanticLabel,
    this.onGradient = false,
  });

  /// 0–1.
  final double value;
  final String semanticLabel;

  /// Lighter track when drawn on the hero gradient.
  final bool onGradient;

  @override
  Widget build(BuildContext context) {
    final semantic = SemanticColors.of(context);
    final v = value.clamp(0.0, 1.0);
    final track = onGradient
        ? semantic.onHero.withValues(alpha: 0.35)
        : semantic.pink.background;
    final fill = onGradient ? semantic.onHero : semantic.brand;
    return Semantics(
      label: semanticLabel,
      value: '${(v * 100).round()}%',
      child: ExcludeSemantics(
        child: SizedBox(
          height: 24,
          child: LayoutBuilder(
            builder: (context, box) {
              final x = box.maxWidth * v;
              return Stack(
                clipBehavior: Clip.none,
                alignment: AlignmentDirectional.centerStart,
                children: [
                  Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: track,
                      borderRadius: BorderRadius.circular(AppSpacing.sm),
                    ),
                  ),
                  Container(
                    width: x,
                    height: 8,
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: BorderRadius.circular(AppSpacing.sm),
                    ),
                  ),
                  PositionedDirectional(
                    start: math.max(0, x - 12),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: semantic.cardSurface,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: semantic.shadow, blurRadius: 6),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.favorite_rounded,
                        size: 14,
                        color: semantic.brand,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
