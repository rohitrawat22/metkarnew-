import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Animated success badge featuring a 2-cycle celebratory entrance:
/// - Cycle 1: Smooth spring elastic entrance of badge, right-tick checkmark, ripple, and sparkles.
/// - Cycle 2: Second celebratory pulse wave where the right checkmark pops with bounce and a fresh ripple wave expands.
/// Slower and smoother animation (~1700ms per cycle) so it looks premium and pleasant.
class AnimatedSuccessCheckBadge extends StatefulWidget {
  final double size;
  final int repeatCount;

  const AnimatedSuccessCheckBadge({
    super.key,
    this.size = 140.0,
    this.repeatCount = 2,
  });

  @override
  State<AnimatedSuccessCheckBadge> createState() =>
      _AnimatedSuccessCheckBadgeState();
}

class _AnimatedSuccessCheckBadgeState extends State<AnimatedSuccessCheckBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  int _currentCycle = 1;

  // Cycle 1 Animations (Entrance)
  late final Animation<double> _c1BadgeScale;
  late final Animation<double> _c1CheckScale;
  late final Animation<double> _c1CheckRotation;
  late final Animation<double> _c1OuterRingScale;
  late final Animation<double> _c1OuterRingOpacity;
  late final Animation<double> _c1MiddleRingScale;
  late final Animation<double> _c1SparkleScale;

  // Cycle 2 Animations (Celebratory Pulse & Second Checkmark Pop)
  late final Animation<double> _c2BadgeScale;
  late final Animation<double> _c2CheckScale;
  late final Animation<double> _c2CheckRotation;
  late final Animation<double> _c2OuterRingScale;
  late final Animation<double> _c2OuterRingOpacity;
  late final Animation<double> _c2MiddleRingScale;
  late final Animation<double> _c2SparkleScale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    );

    // ================== CYCLE 1 (ENTRANCE) ==================
    _c1BadgeScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.60, curve: Curves.elasticOut),
      ),
    );

    _c1CheckScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.20, 0.75, curve: Curves.elasticOut),
      ),
    );

    _c1CheckRotation = Tween<double>(begin: -0.20, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.20, 0.65, curve: Curves.easeOutBack),
      ),
    );

    _c1OuterRingScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.10, 0.85, curve: Curves.easeOutCubic),
      ),
    );

    _c1OuterRingOpacity = Tween<double>(begin: 0.0, end: 0.75).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.10, 0.50, curve: Curves.easeIn),
      ),
    );

    _c1MiddleRingScale = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.05, 0.65, curve: Curves.easeOutBack),
      ),
    );

    _c1SparkleScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.40, 0.90, curve: Curves.elasticOut),
      ),
    );

    // ================== CYCLE 2 (CELEBRATORY POP & RIPPLE) ==================
    _c2BadgeScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.18)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.18, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 65,
      ),
    ]).animate(_controller);

    _c2CheckScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.36)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.36, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 65,
      ),
    ]).animate(_controller);

    _c2CheckRotation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: 0.12)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 30,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.12, end: 0.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 70,
      ),
    ]).animate(_controller);

    _c2OuterRingScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.9, end: 1.32)
            .chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 75,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.32, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 25,
      ),
    ]).animate(_controller);

    _c2OuterRingOpacity = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.75, end: 0.90)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.90, end: 0.70)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 75,
      ),
    ]).animate(_controller);

    _c2MiddleRingScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.15)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.15, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 65,
      ),
    ]).animate(_controller);

    _c2SparkleScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.45)
            .chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.45, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 65,
      ),
    ]).animate(_controller);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (_currentCycle < widget.repeatCount) {
          Future.delayed(const Duration(milliseconds: 320), () {
            if (mounted) {
              setState(() {
                _currentCycle++;
              });
              _controller.forward(from: 0.0);
            }
          });
        }
      }
    });

    _controller.forward();
  }

  void _replayAnimation() {
    if (!_controller.isAnimating) {
      setState(() {
        _currentCycle = 2; // Trigger celebratory pop
      });
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isFirstCycle = _currentCycle == 1;

    return GestureDetector(
      onTap: _replayAnimation,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final double badgeScale =
              isFirstCycle ? _c1BadgeScale.value : _c2BadgeScale.value;
          final double checkScale =
              isFirstCycle ? _c1CheckScale.value : _c2CheckScale.value;
          final double checkRotation =
              isFirstCycle ? _c1CheckRotation.value : _c2CheckRotation.value;
          final double outerRingScale =
              isFirstCycle ? _c1OuterRingScale.value : _c2OuterRingScale.value;
          final double outerRingOpacity = isFirstCycle
              ? _c1OuterRingOpacity.value
              : _c2OuterRingOpacity.value;
          final double middleRingScale = isFirstCycle
              ? _c1MiddleRingScale.value
              : _c2MiddleRingScale.value;
          final double sparkleScale =
              isFirstCycle ? _c1SparkleScale.value : _c2SparkleScale.value;

          return SizedBox(
            width: widget.size,
            height: widget.size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 1. Floating gold dot top right (sparkle)
                Positioned(
                  top: 10,
                  right: 18,
                  child: Transform.scale(
                    scale: sparkleScale,
                    child: Container(
                      width: 11,
                      height: 11,
                      decoration: const BoxDecoration(
                        color: AppColors.authTitleGold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x40D4A017),
                            blurRadius: 6,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. Floating gold dot bottom left (sparkle)
                Positioned(
                  bottom: 18,
                  left: 12,
                  child: Transform.scale(
                    scale: sparkleScale,
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                        color: AppColors.authTitleGold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x40D4A017),
                            blurRadius: 6,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 3. Floating gold dot top left (sparkle)
                Positioned(
                  top: 22,
                  left: 20,
                  child: Transform.scale(
                    scale: sparkleScale,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: AppColors.authTitleGold,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),

                // 4. Outer translucent ripple ring (animated wave)
                Transform.scale(
                  scale: outerRingScale,
                  child: Opacity(
                    opacity: outerRingOpacity.clamp(0.0, 1.0),
                    child: Container(
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFD6EADF).withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ),

                // 5. Middle mint ring
                Transform.scale(
                  scale: middleRingScale,
                  child: Container(
                    width: 94,
                    height: 94,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF8FCCA6),
                    ),
                  ),
                ),

                // 6. Inner solid dark green badge with animated right-tick checkmark
                Transform.scale(
                  scale: badgeScale,
                  child: Container(
                    width: 78,
                    height: 78,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.brandGreenDark,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x30165330),
                          blurRadius: 14,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Transform.scale(
                        scale: checkScale,
                        child: Transform.rotate(
                          angle: checkRotation,
                          child: const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 44,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
