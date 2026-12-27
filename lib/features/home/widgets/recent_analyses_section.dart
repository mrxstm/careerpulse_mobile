
import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/home/widgets/recent_analysis_card.dart';
import 'package:material_ui/material_ui.dart';

class RecentAnalysesSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Recent Analyses", 
              style: TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.w500,
                color:  AppColors.textPrimary
                ),
              ),
              TextButton(
                onPressed: () {}, 
                child: const Text(
                  "See all", 
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 16
                  ),
                )
              ),
          ],
        ),
        SizedBox(height: 12,),

        ListView(
          shrinkWrap: true,
          children: [
            RecentAnalysisCard(
              icon: Icons.work_outline,
              jobTitle: 'Product Designer',
              company: 'Airbnb',
              matchPercentage: '86%',
              date: 'Oct 24, 2026',
              matchColor: AppColors.matchHigh,
              backgroundColor: AppColors.matchHigh.withValues(alpha: 0.15),
            ),
            SizedBox(height: 14,),
            RecentAnalysisCard(
              icon: Icons.code,
              jobTitle: 'React Engineer',
              company: 'Discord',
              matchPercentage: '75%',
              date: 'Oct 21, 2026',
              matchColor: AppColors.matchMedium,
              backgroundColor: AppColors.matchMedium.withValues(alpha: 0.15),

            ),
          ],
        )
      ],
    );
  }
}