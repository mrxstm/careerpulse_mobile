import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/core/widgets/app_header.dart';
import 'package:careerpulse_mobile/features/analyze/widgets/job_posting_section.dart';
import 'package:careerpulse_mobile/features/analyze/widgets/job_url_section.dart';
import 'package:careerpulse_mobile/features/analyze/widgets/resume_upload_section.dart';
import 'package:material_ui/material_ui.dart';

class AnalyzeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Column(
        children: [
          const AppHeader(title: 'New Analysis '),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const ResumeUploadSection(),
                  const SizedBox(height: 12),
                  const JobPostingSection(),
                  const SizedBox(height: 18),
                  const JobUrlSection(),
                  const SizedBox(height: 30),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Analyze Now',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
