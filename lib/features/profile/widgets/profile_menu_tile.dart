import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileMenuTile extends StatelessWidget {
  const new({
    super.key,
    required this.label,
    required this.onTap,
    this.trailingIcon = Icons.chevron_right,
    this.color = AppColors.textPrimary,
    this.iconColor = AppColors.textPrimary,
  });

  final String label;
  final VoidCallback onTap;
  final IconData trailingIcon;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(label, style: TextStyle(color: color, fontSize: 15)),
            ),
            Icon(trailingIcon, size: 20, color: iconColor),
          ],
        ),
      ),
    );
  }
}
