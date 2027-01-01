import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingButton extends StatelessWidget {
  const new({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
        child: Text(
          label,
          style: const TextStyle(color: AppColors.background, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
