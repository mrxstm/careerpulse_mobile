import 'package:careerpulse_mobile/core/widgets/app_header.dart';
import 'package:careerpulse_mobile/features/roadmap/models/dummy_roadmaps.dart';
import 'package:careerpulse_mobile/features/roadmap/models/roadmap_status.dart';
import 'package:careerpulse_mobile/features/roadmap/widgets/roadmap_card.dart';
import 'package:careerpulse_mobile/features/roadmap/widgets/roadmap_filter_tabs.dart';
import 'package:flutter/widgets.dart';

class RoadmapScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {
  // Same order as the tabs: All, In Progress, Completed, Not Started
  static const _filters = <RoadmapStatus?>[
    null,
    RoadmapStatus.inProgress,
    RoadmapStatus.completed,
    RoadmapStatus.notStarted,
  ];

  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final filter = _filters[_selectedTab];
    final visible = filter == null
        ? dummyRoadmapItems
        : dummyRoadmapItems.where((i) => i.roadmap.status == filter).toList();

    return Column(
      children: [
        const AppHeader(title: 'Your Roadmaps'),
        RoadmapFilterTabs(
          selectedIndex: _selectedTab,
          onChanged: (i) => setState(() => _selectedTab = i),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(10),
            itemCount: visible.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, index) {
              final item = visible[index];
              final roadmap = item.roadmap;
              return RoadmapCard(
                title: roadmap.title,
                company: item.company,
                matchPercent: item.matchPercent,
                status: roadmap.status,
                currentWeek: roadmap.completedSteps,
                totalWeeks: roadmap.steps.length,
                footerText: item.footerText,
                onTap: () {},
              );
            },
          ),
        ),
      ],
    );
  }
}
