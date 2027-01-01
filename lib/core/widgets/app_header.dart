import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const new({
    super.key,
    required this.title,
    this.action,
    this.onBackPressed,
  });

  final String title;
  final Widget? action;
  final VoidCallback? onBackPressed;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: onBackPressed ?? () => Navigator.maybePop(context),
        icon: const Icon(
          Icons.arrow_back,
          color: AppColors.primary,
          size: 28,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: true,
      actions: action == null ? null : [action!],
    );
  }
}
