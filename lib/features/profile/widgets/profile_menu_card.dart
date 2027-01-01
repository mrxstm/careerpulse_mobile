import 'package:careerpulse_mobile/core/theme/app_colors.dart';
import 'package:careerpulse_mobile/features/profile/widgets/profile_card_surface.dart';
import 'package:material_ui/material_ui.dart';

class ProfileMenuCard extends StatelessWidget {
  const new({super.key, required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return ProfileCardSurface(
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(color: AppColors.border, height: 1),
            items[i],
          ],
        ],
      ),
    );
  }
}
