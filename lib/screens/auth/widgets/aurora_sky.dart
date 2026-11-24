import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Whyse brand colors for the night-sky sign-in screen.
class WhyseNight {
  WhyseNight._();

  static const Color sky = Color(0xFF0E2233); // brand navy
  static const Color aurora = Color(0xFF21C8A8); // aurora green
  static const Color teal = Color(0xFF16A6B6);
  static const Color blue = Color(0xFF3478C5);

  /// Main call-to-action fill (navy text on it).
  static const LinearGradient action = LinearGradient(
    colors: [aurora, teal, blue],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

/// Navy night sky with slowly drifting northern-lights ribbons and stars.
/// Fills its parent; meant to sit behind content in a [Stack].
class AuroraSky extends StatefulWidget {
  const AuroraSky({super.key});

  @override
  State<AuroraSky> createState() => _AuroraSkyState();
}

class _AuroraSkyState extends State<AuroraSky>
    with SingleTickerProviderStateMixin {
  /// One clock for every sky in the app, so the splash and login skies are
  /// in the same position when one screen fades into the other.
  static final Stopwatch _clock = Stopwatch()..start();

  /// Seconds for the ribbons to drift one way and back.
  static const double _period = 20;

  late final Ticker _ticker = createTicker((_) => setState(() {}));
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Respect "Reduce Motion".
    _reduceMotion = MediaQuery.of(context).disableAnimations;
    if (_reduceMotion) {
      _ticker.stop();
    } else if (!_ticker.isActive) {
      _ticker.start();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  double get _phase {
    if (_reduceMotion) return 0.5;
    final secs = _clock.elapsedMilliseconds / 1000;
    return 0.5 - 0.5 * math.cos(2 * math.pi * secs / _period);
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: ColoredBox(
          color: WhyseNight.sky,
          child: LayoutBuilder(
            builder: (context, box) {
              final t = _phase;
              return Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  _ribbon(
                    box,
                    t: t,
                    top: 0.06,
                    height: 0.20,
                    opacity: 0.55,
                    colors: const [WhyseNight.aurora, WhyseNight.teal],
                  ),
                  _ribbon(
                    box,
                    t: 1 - t,
                    top: 0.20,
                    height: 0.15,
                    opacity: 0.45,
                    colors: const [WhyseNight.teal, WhyseNight.blue],
                  ),
                  _ribbon(
                    box,
                    t: t,
                    top: 0.34,
                    height: 0.11,
                    opacity: 0.30,
                    colors: const [WhyseNight.blue, WhyseNight.aurora],
                  ),
                  const Positioned.fill(
                    child: CustomPaint(painter: _StarsPainter()),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _ribbon(
    BoxConstraints box, {
    required double t,
    required double top,
    required double height,
    required double opacity,
    required List<Color> colors,
  }) {
    final w = box.maxWidth;
    final h = box.maxHeight;
    return Positioned(
      left: -0.25 * w + (t - 0.5) * 0.16 * w,
      top: top * h,
      width: 1.5 * w,
      height: height * h,
      child: Transform.rotate(
        angle: (-10 + 7 * t) * math.pi / 180,
        child: Transform.scale(
          scaleY: 0.8 + 0.45 * t,
          child: Opacity(
            opacity: opacity,
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 28, sigmaY: 28),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(h),
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      colors[0],
                      colors[1],
                      Colors.transparent,
                    ],
                    stops: const [0.12, 0.38, 0.6, 0.86],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StarsPainter extends CustomPainter {
  const _StarsPainter();

  // (x, y, radius, opacity) as fractions of the canvas.
  static const _stars = [
    (0.12, 0.18, 0.6, 0.6),
    (0.72, 0.12, 0.6, 0.55),
    (0.85, 0.35, 0.9, 0.65),
    (0.30, 0.42, 0.6, 0.45),
    (0.55, 0.08, 0.6, 0.6),
    (0.08, 0.60, 0.9, 0.4),
    (0.92, 0.55, 0.6, 0.45),
    (0.45, 0.30, 0.6, 0.35),
    (0.22, 0.05, 0.6, 0.5),
    (0.64, 0.48, 0.9, 0.4),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final (x, y, r, o) in _stars) {
      paint.color = Colors.white.withValues(alpha: o);
      canvas.drawCircle(
        Offset(x * size.width, y * size.height),
        r * 1.6,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
