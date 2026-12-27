
import 'package:careerpulse_mobile/features/home/widgets/home_action_buttons.dart';
import 'package:careerpulse_mobile/features/home/widgets/home_header.dart';
import 'package:careerpulse_mobile/features/home/widgets/recent_analyses_section.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onAnalyzeTap;
  final VoidCallback onRoadmapTap;
  const new({super.key, required this.onAnalyzeTap, required this.onRoadmapTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         const HomeHeader(),
         SizedBox(height: 20,),
         Row(
          children: [
           SizedBox(width: 8,),
           Text("What do you want to do?", style: TextStyle(fontSize: 20),)
          ],
         ),
         
         SizedBox(height: 12,),
          
         HomeActionButtons(
           onAnalyzeTap: onAnalyzeTap,
           onRoadmapTap: onRoadmapTap,
         ),
          
         SizedBox(height: 30,),
          
         RecentAnalysesSection()
       ],
      ),
    );
  }
}