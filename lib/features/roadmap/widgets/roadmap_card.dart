import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/roadmap/models/roadmap_status.dart';
import 'package:material_ui/material_ui.dart';

class RoadmapCard extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    required this.company,
    required this.matchPercent,
    required this.status,
    required this.currentWeek,
    required this.totalWeeks,
    required this.footerText,
    required this.onTap,
  });

  final String title;
  final String company;
  final int matchPercent;
  final RoadmapStatus status;
  final int currentWeek;
  final int totalWeeks;
  final String footerText;
  final VoidCallback onTap;

  bool get _notStarted => status == RoadmapStatus.notStarted;
  double get _progress => totalWeeks == 0 ? 0 : currentWeek / totalWeeks;

  @override
  Widget build(BuildContext context) {
    final color = status.color;
    final percent = (_progress * 100).round();
    final leftLabel = _notStarted
        ? '0 OF $totalWeeks WEEKS'
        : 'WEEK $currentWeek OF $totalWeeks';
    final rightLabel = _notStarted ? 'NOT STARTED' : '$percent% COMPLETE';

    return Material(
      color: AppColors.surface,
      clipBehavior:
          Clip.antiAlias, // clips the accent bar to the rounded corners
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            if (!_notStarted)
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Container(width: 3, color: color),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: _notStarted
                                ? AppColors.textMuted
                                : AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _StatusChip(status: status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text.rich(
                    TextSpan(
                      style: const TextStyle(fontSize: 13),
                      children: [
                        TextSpan(
                          text: company,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const TextSpan(
                          text: '  ·  ',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                        TextSpan(
                          text: '$matchPercent% match',
                          style: TextStyle(color: color),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(leftLabel, style: _labelStyle(AppColors.textMuted)),
                      Text(rightLabel, style: _labelStyle(color)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _ProgressBar(value: _progress, color: color),
                  const SizedBox(height: 14),
                  const Divider(color: AppColors.border, height: 1),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        footerText,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        '${status.cta} →',
                        style: TextStyle(
                          color: status.ctaColor,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

TextStyle _labelStyle(Color color) =>
    TextStyle(color: color, fontSize: 11, letterSpacing: 0.5);

// Colours depend on the theme, so they live here and not in the model file.
extension on RoadmapStatus {
  Color get color => switch (this) {
    RoadmapStatus.inProgress => AppColors.primary,
    RoadmapStatus.completed => AppColors.success,
    RoadmapStatus.notStarted => AppColors.textMuted,
  };

  Color get ctaColor => switch (this) {
    RoadmapStatus.inProgress => AppColors.primary,
    RoadmapStatus.completed => AppColors.textPrimary,
    RoadmapStatus.notStarted => AppColors.primary.withValues(alpha: 0.5),
  };
}

class _StatusChip extends StatelessWidget {
  const new({required this.status});

  final RoadmapStatus status;

  @override
  Widget build(BuildContext context) {
    final c = status.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: c.withValues(alpha: 0.4)),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: c,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const new({required this.value, required this.color});

  final double value; // 0.0 - 1.0
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(2),
      child: SizedBox(
        height: 4,
        child: Stack(
          children: [
            const ColoredBox(color: AppColors.border, child: SizedBox.expand()),
            FractionallySizedBox(
              widthFactor: value.clamp(0.0, 1.0).toDouble(),
              child: ColoredBox(color: color, child: const SizedBox.expand()),
            ),
          ],
        ),
      ),
    );
  }
}
