import 'dart:math' as math;
import 'dart:ui';

import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SkillCardsIllustration extends StatelessWidget {
  const SkillCardsIllustration({super.key});

  // Figma rotates counter-clockwise, Flutter clockwise, so the signs are flipped.
  static Widget _tilt(double degrees, Widget child) =>
      Transform.rotate(angle: degrees * math.pi / 180, child: child);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 334,
      height: 301,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Align(
            alignment: const Alignment(-0.5, -0.43),
            child: _tilt(-10, const _HaveCard()),
          ),
          Align(
            alignment: const Alignment(0.51, -0.49),
            child: _tilt(-8, const _BuildCard()),
          ),
          // Last in the list = drawn on top
          Align(
            alignment: const Alignment(-0.03, 0.42),
            child: _tilt(12, const _GlassCard()),
          ),
        ],
      ),
    );
  }
}

class _HaveCard extends StatelessWidget {
  const _HaveCard();

  @override
  Widget build(BuildContext context) {
    final chipFill = AppColors.onPrimary.withValues(alpha: 0.14);

    return Container(
      width: 146,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_outlined,
              size: 24, color: AppColors.onPrimary),
          const SizedBox(height: 5),
          const Text(
            'Skills you have',
            style: TextStyle(color: AppColors.onPrimary, fontSize: 11),
          ),
          const Text(
            '3 of 5',
            style: TextStyle(
              color: AppColors.onPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: [
              _Chip('Flutter', fill: chipFill, color: AppColors.onPrimary),
              _Chip('Dart', fill: chipFill, color: AppColors.onPrimary),
              _Chip('Git', fill: chipFill, color: AppColors.onPrimary),
            ],
          ),
        ],
      ),
    );
  }
}

class _BuildCard extends StatelessWidget {
  const _BuildCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 146,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.track_changes, size: 24, color: Colors.white),
          SizedBox(height: 5),
          Text(
            'Skills to build',
            style: TextStyle(color: Colors.white, fontSize: 11),
          ),
          Text(
            '2 to go',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: [
              _Chip('Testing', border: Colors.white70, color: Colors.white),
              _Chip('CI/CD', border: Colors.white70, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard();

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.all(Radius.circular(24));

    return Container(
      width: 142,
      height: 142,
      decoration: BoxDecoration(
        borderRadius: radius,
        // soft lavender glow behind the card
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.22),
            blurRadius: 50,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        // BackdropFilter blurs whatever is behind the card (the glass effect)
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.88),
              borderRadius: radius,
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.5),
              ),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.trending_up,
                    size: 36, color: AppColors.primary),
                SizedBox(height: 10),
                Text(
                  'Close Your\nSkill Gaps',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, {this.fill, this.border, required this.color});

  final String label;
  final Color? fill;
  final Color? border;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(999),
        border: border == null ? null : Border.all(color: border!),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}