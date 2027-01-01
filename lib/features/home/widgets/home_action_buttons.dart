import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class HomeActionButton extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.textColor,
    required this.border,
    required this.onTap,
  });

  final String icon;
  final String label;
  final Color color;
  final Color textColor;
  final BorderSide border;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: border,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SvgPicture.asset(icon, width: 35, height: 35),
              const SizedBox(height: 28),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeActionButtons extends StatelessWidget {
  const new({
    super.key,
    required this.onAnalyzeTap,
    required this.onRoadmapTap,
  });

  final VoidCallback onAnalyzeTap;
  final VoidCallback onRoadmapTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: HomeActionButton(
            onTap: onAnalyzeTap,
            icon: 'assets/icons/analyze_action.svg',
            label: 'Analyze Resume',
            color: AppColors.primary,
            textColor: AppColors.background,
            border: BorderSide.none,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: HomeActionButton(
            onTap: onRoadmapTap,
            icon: 'assets/icons/roadmap_action.svg',
            label: 'View Roadmaps',
            color: AppColors.surface,
            textColor: AppColors.textPrimary,
            border: const BorderSide(color: AppColors.secondary, width: 0.8),
          ),
        ),
      ],
    );
  }
}
