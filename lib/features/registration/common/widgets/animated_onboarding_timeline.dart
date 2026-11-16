import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingTimelineStep {
  final String title;
  final String? subtitle;
  final IconData icon;

  const OnboardingTimelineStep({
    required this.title,
    this.subtitle,
    required this.icon,
  });
}

/// Reusable dynamic onboarding timeline for Registration Success screens.
///
/// Animation sequence:
/// 1. Waits until the upper checkmark badge animation is halfway (~850ms).
/// 2. Slowly and smoothly animates the connecting line from Step 1 ('Registration Submitted')
///    downwards to Step 2 ('Document Verification').
/// 3. When the line reaches Step 2, Step 2 pops into view with a gentle elastic bounce
///    and a slow continuous rotating sync indicator.
/// 4. Step 3 ('Restaurant Activated' / 'Account Activation') remains in pending state
///    until future backend verification is connected.
class AnimatedOnboardingTimeline extends StatefulWidget {
  final List<OnboardingTimelineStep> steps;
  final Duration startDelay;
  final Duration lineFillDuration;

  const AnimatedOnboardingTimeline({
    super.key,
    required this.steps,
    this.startDelay = const Duration(milliseconds: 850),
    this.lineFillDuration = const Duration(milliseconds: 1400),
  });

  @override
  State<AnimatedOnboardingTimeline> createState() =>
      _AnimatedOnboardingTimelineState();
}

class _AnimatedOnboardingTimelineState extends State<AnimatedOnboardingTimeline>
    with TickerProviderStateMixin {
  late final AnimationController _lineController;
  late final Animation<double> _lineProgress;

  late final AnimationController _step2PopController;
  late final Animation<double> _step2Scale;

  late final AnimationController _syncSpinController;

  bool _isStep2Active = false;

  @override
  void initState() {
    super.initState();

    // 1. Line progress animation (flows slowly from Step 1 to Step 2)
    _lineController = AnimationController(
      vsync: this,
      duration: widget.lineFillDuration,
    );

    _lineProgress = CurvedAnimation(
      parent: _lineController,
      curve: Curves.easeInOutCubic,
    );

    // 2. Step 2 pop animation when line arrives
    _step2PopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _step2Scale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _step2PopController,
        curve: Curves.elasticOut,
      ),
    );

    // 3. Continuous slow sync spin for active document verification
    _syncSpinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _lineProgress.addListener(() {
      if (_lineProgress.value >= 0.95 && !_isStep2Active) {
        if (mounted) {
          setState(() {
            _isStep2Active = true;
          });
          _step2PopController.forward();
          _syncSpinController.repeat();
        }
      }
    });

    // Start line animation when the upper checkmark animation is halfway
    Future.delayed(widget.startDelay, () {
      if (mounted) {
        _lineController.forward();
      }
    });
  }

  @override
  void dispose() {
    _lineController.dispose();
    _step2PopController.dispose();
    _syncSpinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.steps.length < 3) return const SizedBox.shrink();

    final step1 = widget.steps[0];
    final step2 = widget.steps[1];
    final step3 = widget.steps[2];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ================= STEP 1: Registration Submitted (Completed) =================
        _buildStepRow(
          icon: _buildStep1Icon(step1.icon),
          title: step1.title,
          subtitle: step1.subtitle,
          titleColor: const Color(0xFF1E293B),
          subtitleColor: const Color(0xFF64748B),
          showLine: true,
          lineWidget: _buildAnimatedLine1To2(),
        ),

        // ================= STEP 2: Document Verification (Dynamic Fill -> Active) =================
        _buildStepRow(
          icon: _buildStep2Icon(step2.icon),
          title: step2.title,
          subtitle: step2.subtitle,
          titleColor: _isStep2Active
              ? const Color(0xFF1E293B)
              : const Color(0xFF64748B),
          subtitleColor: _isStep2Active
              ? AppColors.appBarTitleGold
              : const Color(0xFF94A3B8),
          showLine: true,
          lineWidget: _buildStaticPendingLine2To3(),
        ),

        // ================= STEP 3: Activated / Activation (Pending) =================
        _buildStepRow(
          icon: _buildStep3Icon(step3.icon),
          title: step3.title,
          subtitle: step3.subtitle,
          titleColor: const Color(0xFF94A3B8),
          subtitleColor: const Color(0xFFCBD5E1),
          showLine: false,
          lineWidget: null,
        ),
      ],
    );
  }

  Widget _buildStepRow({
    required Widget icon,
    required String title,
    required String? subtitle,
    required Color titleColor,
    required Color subtitleColor,
    required bool showLine,
    required Widget? lineWidget,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            icon,
            if (showLine && lineWidget != null) lineWidget,
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 13.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                if (showLine) const SizedBox(height: 14),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Step 1: Green completed circle with check
  Widget _buildStep1Icon(IconData icon) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: AppColors.brandGreenDark,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          icon,
          size: 14,
          color: Colors.white,
        ),
      ),
    );
  }

  // Dynamic connecting line from Step 1 to Step 2
  Widget _buildAnimatedLine1To2() {
    const double lineHeight = 34.0;

    return AnimatedBuilder(
      animation: _lineProgress,
      builder: (context, _) {
        final progress = _lineProgress.value;

        return SizedBox(
          width: 24,
          height: lineHeight,
          child: Center(
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                // 1. Inactive background track (grey)
                Container(
                  width: 2.5,
                  height: lineHeight,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),

                // 2. Dynamic animated filling line (flows slowly from top to bottom)
                Container(
                  width: 2.5,
                  height: lineHeight * progress,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.brandGreenDark,
                        AppColors.appBarTitleGold,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(1.5),
                    boxShadow: progress > 0.1
                        ? [
                            BoxShadow(
                              color: AppColors.appBarTitleGold.withValues(alpha: 0.5),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ]
                        : null,
                  ),
                ),

                // 3. Glowing leading tip at head of the moving line
                if (progress > 0.05 && progress < 0.98)
                  Positioned(
                    top: (lineHeight * progress) - 3,
                    child: Container(
                      width: 5.5,
                      height: 5.5,
                      decoration: const BoxDecoration(
                        color: AppColors.appBarTitleGold,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.appBarTitleGold,
                            blurRadius: 6,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Step 2: Document Verification icon (transitions to active when line reaches it)
  Widget _buildStep2Icon(IconData icon) {
    return AnimatedBuilder(
      animation: Listenable.merge([_step2PopController, _syncSpinController]),
      builder: (context, _) {
        final scale = _isStep2Active ? _step2Scale.value : 1.0;
        final spinAngle =
            _isStep2Active ? _syncSpinController.value * 2 * math.pi : 0.0;

        return Transform.scale(
          scale: scale,
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: _isStep2Active
                  ? AppColors.appBarTitleGold
                  : const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
              border: _isStep2Active
                  ? null
                  : Border.all(color: const Color(0xFFCBD5E1), width: 1.0),
              boxShadow: _isStep2Active
                  ? [
                      BoxShadow(
                        color: AppColors.appBarTitleGold.withValues(alpha: 0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Transform.rotate(
                angle: spinAngle,
                child: Icon(
                  icon,
                  size: 14,
                  color: _isStep2Active ? Colors.white : const Color(0xFF64748B),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Static line from Step 2 to Step 3 (remains grey pending backend verification)
  Widget _buildStaticPendingLine2To3() {
    const double lineHeight = 34.0;

    return Container(
      width: 2.5,
      height: lineHeight,
      margin: const EdgeInsets.symmetric(horizontal: 10.75),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(1.5),
      ),
    );
  }

  // Step 3: Pending inactive circle
  Widget _buildStep3Icon(IconData icon) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFCBD5E1),
          width: 1.0,
        ),
      ),
      child: Center(
        child: Icon(
          icon,
          size: 13,
          color: const Color(0xFF94A3B8),
        ),
      ),
    );
  }
}
