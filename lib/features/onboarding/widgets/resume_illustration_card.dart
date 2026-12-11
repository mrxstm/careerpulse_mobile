import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ResumeIllustrationCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 342,
      height: 328,
      child: Stack(
        // we can stack child on top in a stack
        clipBehavior: Clip.none, // this means overflow is allowed
        children: [
          // soft circle behind other elements
          Positioned(
            left: 8,
            top: 0,
            child: Container(
              width: 328,
              height: 328,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.04),
              ),
            ),
          ),

          const Positioned(left: 68, top: 26, child: _ResumeCard()),
          const Positioned(left: 216, top: 6, child: _AiPill()),
          const Positioned(left: 0, top: 94, child: _SkillChip('Flutter')),
          const Positioned(left: 266, top: 138, child: _SkillChip('Dart')),
          const Positioned(left: 0, top: 198, child: _SkillChip('Teamwork')),
          const Positioned(left: 238, top: 236, child: _MatchScore()),
        ],
      ),
    );
  }
}

// text lines of fake resume contents
Widget _bar(double width, Color color) {
  return Container(
    width: width,
    height: 8,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(4),
    ),
  );
}

class _ResumeCard extends StatelessWidget {
  const _ResumeCard();

  @override
  Widget build(BuildContext context) {
    final line = AppColors.textSecondary.withValues(alpha: 0.22);

    return Container(
      width: 208,
      height: 276,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          // Avatar + name lines
          Positioned(
            left: 16,
            top: 16,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.14),
              ),
              child: const Icon(
                Icons.person_outline,
                size: 20,
                color: AppColors.primary,
              ),
            ),
          ),
          Positioned(
            left: 62,
            top: 24,
            child: _bar(90, AppColors.textSecondary.withValues(alpha: 0.8)),
          ),
          Positioned(
            left: 62,
            top: 40,
            child: _bar(60, AppColors.textSecondary.withValues(alpha: 0.25)),
          ),

          // Section 1
          Positioned(left: 34, top: 76, child: _bar(70, AppColors.primary)),
          Positioned(left: 34, top: 98, child: _bar(150, line)),
          Positioned(left: 34, top: 116, child: _bar(138, line)),
          Positioned(left: 34, top: 134, child: _bar(150, line)),

          // Section 2
          Positioned(left: 34, top: 170, child: _bar(56, AppColors.primary)),
          Positioned(left: 34, top: 192, child: _bar(148, line)),
          Positioned(left: 34, top: 210, child: _bar(112, line)),
          Positioned(left: 34, top: 228, child: _bar(132, line)),
        ],
      ),
    );
  }
}


class _AiPill extends StatelessWidget {
  const _AiPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome, size: 16, color: AppColors.onPrimary),
          SizedBox(width: 8),
          Text(
            'AI analysis',
            style: TextStyle(
              color: AppColors.onPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}


class _SkillChip extends StatelessWidget {
  const _SkillChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: AppColors.chipSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check, size: 14, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}


class _MatchScore extends StatelessWidget {
  const _MatchScore();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 103,
      height: 84,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '78%',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Job match',
            style: TextStyle(color: AppColors.textMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}


