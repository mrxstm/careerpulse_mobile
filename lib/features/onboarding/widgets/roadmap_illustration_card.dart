

import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class RoadmapIllustration extends StatelessWidget {
  const RoadmapIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 351,
      height: 312,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Connector lines (drawn first so the nodes sit on top)
          Positioned(
            left: 17,
            top: 64,
            child: Container(
              width: 2,
              height: 72,
              color: AppColors.primary,
            ),
          ),
          Positioned(
            left: 17,
            top: 172,
            child: Container(
              width: 2,
              height: 72,
              color: AppColors.textSecondary.withValues(alpha: 0.25),
            ),
          ),

          // Milestone cards
          const Positioned(
            left: 50,
            top: 0,
            child: _MilestoneCard(
              title: 'Learn the fundamentals',
              status: 'Completed',
              statusColor: AppColors.textMuted,
              progress: 1,
            ),
          ),
          const Positioned(
            left: 50,
            top: 108,
            child: _MilestoneCard(
              title: 'Build real projects',
              status: 'In progress · 50%',
              statusColor: AppColors.primary,
              progress: 0.5,
              highlighted: true,
            ),
          ),
          const Positioned(
            left: 50,
            top: 216,
            child: _MilestoneCard(
              title: 'Land the opportunity',
              status: 'Up next',
              statusColor: AppColors.textMuted,
              progress: 0,
            ),
          ),

          // Timeline nodes
          const Positioned(
            left: 0,
            top: 28,
            child: _Node(
              icon: Icons.check,
              filled: true,
              color: AppColors.onPrimary,
            ),
          ),
          const Positioned(
            left: 0,
            top: 136,
            child: _Node(
              icon: Icons.play_arrow_outlined,
              color: AppColors.primary,
              borderColor: AppColors.primary,
            ),
          ),
          Positioned(
            left: 0,
            top: 244,
            child: _Node(
              icon: Icons.flag_outlined,
              color: AppColors.textSecondary.withValues(alpha: 0.7),
              borderColor: AppColors.textSecondary.withValues(alpha: 0.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _Node extends StatelessWidget {
  const _Node({
    required this.icon,
    required this.color,
    this.filled = false,
    this.borderColor,
  });

  final IconData icon;
  final Color color;
  final bool filled;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? AppColors.primary : AppColors.surface,
        border: borderColor == null
            ? null
            : Border.all(color: borderColor!, width: 2),
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }
}

class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard({
    required this.title,
    required this.status,
    required this.statusColor,
    required this.progress,
    this.highlighted = false,
  });

  final String title;
  final String status;
  final Color statusColor;
  final double progress; // 0.0 - 1.0
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 301,
      height: 96,
      padding: const EdgeInsets.fromLTRB(18, 15, 18, 0),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: highlighted
              ? AppColors.primary.withValues(alpha: 0.5)
              : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(status, style: TextStyle(color: statusColor, fontSize: 12)),
          const SizedBox(height: 13),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor:
                  AppColors.textSecondary.withValues(alpha: 0.14),
              valueColor:
                  const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}