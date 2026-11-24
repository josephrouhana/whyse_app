import 'package:flutter/material.dart';
import 'package:redstreakapp/core/constants/text_style.dart';
import 'package:redstreakapp/screens/auth/widgets/aurora_sky.dart';

/// "whyse" wordmark plus tagline, shared by the splash and login screens.
///
/// Wrapped in a [Hero], so when the splash hands over to login the mark
/// glides from the middle of the screen up into the login sky.
/// With [animateIn] the letters rise in, the green "y" drops into place,
/// then the tagline fades in (the splash). Without it, it's static (login).
class WhyseBrandMark extends StatelessWidget {
  const WhyseBrandMark({super.key, this.animateIn = false});

  static const heroTag = 'whyse-brand-mark';
  static const tagline = 'Read a little every day. Stay curious.';

  final bool animateIn;

  @override
  Widget build(BuildContext context) {
    final animate = animateIn && !MediaQuery.of(context).disableAnimations;
    return Hero(
      tag: heroTag,
      child: Material(
        type: MaterialType.transparency,
        child: Semantics(
          label: 'Whyse. $tagline',
          excludeSemantics: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Wordmark(animate: animate),
              const SizedBox(height: 14),
              _Appear(
                animate: animate,
                delay: const Duration(milliseconds: 950),
                rise: 8,
                child: Text(
                  tagline,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.medium(
                    fontSize: 17,
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.animate});

  static const double _size = 64;

  final bool animate;

  static TextStyle _style(Color color) =>
      WhyseWordmark.style(fontSize: _size, color: color);

  @override
  Widget build(BuildContext context) {
    final letters = _style(Colors.white);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        _Appear(
          animate: animate,
          rise: 18,
          scaleFrom: 0.94,
          child: Text('wh', style: letters),
        ),
        // The "y" drops in last with a small bounce.
        _Appear(
          animate: animate,
          delay: const Duration(milliseconds: 450),
          duration: const Duration(milliseconds: 750),
          rise: -26,
          curve: Curves.easeOutBack,
          child: Text('y', style: _style(WhyseNight.aurora)),
        ),
        _Appear(
          animate: animate,
          delay: const Duration(milliseconds: 120),
          rise: 18,
          scaleFrom: 0.94,
          child: Text('se', style: letters),
        ),
      ],
    );
  }
}

/// Fades its child in while moving it [rise] px up (negative = down) and
/// scaling from [scaleFrom], once. Static when [animate] is false.
class _Appear extends StatelessWidget {
  const _Appear({
    required this.animate,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.rise = 12,
    this.scaleFrom = 1,
    this.curve = const Cubic(0.2, 0.8, 0.2, 1),
  });

  final bool animate;
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double rise;
  final double scaleFrom;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    if (!animate) return child;
    final total = delay + duration;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1),
      builder: (context, t, child) {
        final eased = curve.transform(t);
        return Opacity(
          opacity: Curves.easeOut.transform(t).clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, rise * (1 - eased)),
            child: Transform.scale(
              scale: scaleFrom + (1 - scaleFrom) * eased,
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}

/// The Whyse wordmark: lowercase "whyse" in Bricolage Grotesque Bold with
/// the "y" in the accent colour. Use this wherever the app shows the logo.
class WhyseWordmark extends StatelessWidget {
  const WhyseWordmark({
    super.key,
    this.fontSize = 64,
    this.letters = Colors.white,
    this.accent = WhyseNight.aurora,
  });

  /// Navy letters, teal "y" (#0F8F9A, 3.9:1 on white) for light screens.
  const WhyseWordmark.onLight({super.key, this.fontSize = 64})
    : letters = WhyseNight.sky,
      accent = const Color(0xFF0F8F9A);

  final double fontSize;
  final Color letters;
  final Color accent;

  static TextStyle style({required double fontSize, required Color color}) =>
      TextStyle(
        fontFamily: 'BricolageGrotesque',
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        fontVariations: const [
          FontVariation('wght', 700),
          FontVariation('opsz', 72),
        ],
        letterSpacing: -0.03 * fontSize,
        height: 1.0,
        color: color,
      );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Whyse',
      excludeSemantics: true,
      child: Text.rich(
        TextSpan(
          style: style(fontSize: fontSize, color: letters),
          children: [
            const TextSpan(text: 'wh'),
            TextSpan(
              text: 'y',
              style: TextStyle(color: accent),
            ),
            const TextSpan(text: 'se'),
          ],
        ),
      ),
    );
  }
}
