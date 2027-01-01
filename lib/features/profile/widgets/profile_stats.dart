import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileStats extends StatelessWidget {
  const new({
    super.key,
    required this.analyses,
    required this.roadmaps,
    required this.bestScore,
  });

  final String analyses;
  final String roadmaps;
  final String bestScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: _StatItem(value: analyses, label: 'Analyses'),
              ),
              const VerticalDivider(width: 1, color: AppColors.border),
              Expanded(
                child: _StatItem(value: roadmaps, label: 'Roadmaps'),
              ),
              const VerticalDivider(width: 1, color: AppColors.border),
              Expanded(
                child: _StatItem(value: bestScore, label: 'Best Score'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const Divider(color: AppColors.border, height: 1),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  const new({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
