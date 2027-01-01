import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class RecentAnalysisCard extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.jobTitle,
    required this.company,
    required this.matchPercentage,
    required this.date,
    required this.matchColor,
    required this.backgroundColor,
  });

  final IconData icon;
  final String jobTitle;
  final String company;
  final String matchPercentage;
  final String date;
  final Color matchColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                jobTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                company,
                textAlign: TextAlign.start,
              ),
            ],
          ),
          Column(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: backgroundColor,
                ),
                child: Text(
                  '$matchPercentage Match',
                  style: TextStyle(color: matchColor),
                ),
              ),
              const SizedBox(height: 8),
              Text(date),
            ],
          ),
        ],
      ),
    );
  }
}
