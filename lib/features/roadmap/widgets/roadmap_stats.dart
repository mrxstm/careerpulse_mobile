import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class RoadmapStats extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStat(
            value: '05',
            label: 'Total Roadmaps',
          ),
        ),
        Expanded(
          child: _buildStat(
            value: '02',
            label: 'In Progress',
          ),
        ),
        Expanded(
          child: _buildStat(
            value: '03',
            label: 'Completed',
          ),
        ),
      ],
    );
  }

  Widget _buildStat({
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
