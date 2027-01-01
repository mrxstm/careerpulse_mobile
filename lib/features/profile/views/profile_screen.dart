import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_analysis_reports.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_information.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_menu_card.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_menu_tile.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_resume_tile.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_section_card.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_stats.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 24);

    return ListView(
      children: [
        const ProfileInformation(
          initials: 'SS',
          name: 'Satyam Shrestha',
          email: 'satyam@careerpulse.ai',
          memberSince: 'Jan 2025',
        ),
        gap,
        const ProfileStats(
          analyses: '6',
          roadmaps: '3',
          bestScore: '82',
        ),
        const SizedBox(height: 50),
        ProfileSectionCard(
          title: 'Saved Resumes',
          subtitle: '2 files',
          child: Column(
            children: [
              ProfileResumeTile(
                fileName: 'resume_1.pdf',
                uploadedOn: 'Jan 12, 2025',
                onEdit: () {},
                onDelete: () {},
              ),
              ProfileResumeTile(
                fileName: 'resume_2.pdf',
                uploadedOn: 'Jan 02, 2025',
                onEdit: () {},
                onDelete: () {},
              ),
              const Divider(color: AppColors.border, height: 24),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    '+ Upload New Resume',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        gap,
        ProfileAnalysisReports(onViewAll: () {}),
        gap,
        ProfileMenuCard(
          items: [
            ProfileMenuTile(label: 'Notifications', onTap: () {}),
            ProfileMenuTile(label: 'Account & Security', onTap: () {}),
            ProfileMenuTile(label: 'Privacy', onTap: () {}),
            ProfileMenuTile(label: 'Help & Support', onTap: () {}),
            ProfileMenuTile(
              label: 'Log Out',
              trailingIcon: Icons.logout,
              color: AppColors.error,
              iconColor: AppColors.error,
              onTap: () {},
            ),
          ],
        ),
        gap, 
      ],
    );
  }
}