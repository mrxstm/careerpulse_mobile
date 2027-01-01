import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:material_ui/material_ui.dart';

class ResumeUploadSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Resume',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 20,
              height: 2,
            ),
          ),
          const SizedBox(height: 10),
          DottedBorder(
            options: const RoundedRectDottedBorderOptions(
              color: AppColors.border,
              strokeWidth: 1.5,
              radius: Radius.circular(12),
              dashPattern: [6, 4],
            ),
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.surface,
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.upload_file_outlined,
                    size: 32,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Tap to upload your resume',
                    style: TextStyle(
                      fontSize: 17,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'PDF or DOCX · Max 5MB',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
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
