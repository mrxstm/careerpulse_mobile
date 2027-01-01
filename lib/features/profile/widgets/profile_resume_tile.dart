import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileResumeTile extends StatelessWidget {
  const new({
    super.key,
    required this.fileName,
    required this.uploadedOn,
    required this.onEdit,
    required this.onDelete,
  });

  final String fileName;
  final String uploadedOn;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Uploaded on $uploadedOn',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          _ActionText(label: 'Edit', color: AppColors.primary, onTap: onEdit),
          const SizedBox(width: 16),
          _ActionText(
            label: 'Delete',
            color: AppColors.textSecondary,
            onTap: onDelete,
          ),
        ],
      ),
    );
  }
}

class _ActionText extends StatelessWidget {
  const new({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(label, style: TextStyle(color: color, fontSize: 13)),
      ),
    );
  }
}
