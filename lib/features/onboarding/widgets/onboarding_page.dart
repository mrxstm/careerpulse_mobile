import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';

class OnboardingPage extends StatelessWidget {
  const new({
    super.key,
    required this.illustration,
    required this.title,
    required this.description,
  });

  final Widget illustration;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: illustration,
              ),
            ),
          ),

          const SizedBox(
            height: 28,
          ),

          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 28,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(
            height: 24,
          ),
        ],
      ),
    );
  }
}
