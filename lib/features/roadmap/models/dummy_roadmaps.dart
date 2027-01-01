import 'package:careerpulse_mobile/features/roadmap/models/roadmap.dart';
import 'package:careerpulse_mobile/features/roadmap/models/roadmap_list_item.dart';
import 'package:careerpulse_mobile/features/roadmap/models/roadmap_step.dart';

List<RoadmapStep> _steps(
  String roadmapId, {
  required int total,
  required int done,
}) {
  return List.generate(
    total,
    (i) => RoadmapStep(
      id: '$roadmapId-${i + 1}',
      roadmapId: roadmapId,
      stepOrder: i + 1,
      estimatedDuration: '1 week',
      completed: i < done,
    ),
  );
}

final dummyRoadmapItems = <RoadmapListItem>[
  RoadmapListItem(
    roadmap: Roadmap(
      id: '1',
      analysisId: '1',
      title: 'Senior React Developer',
      description: 'Close the gaps for a senior React role.',
      estimatedDuration: '8 weeks',
      steps: _steps('1', total: 8, done: 2),
    ),
    company: 'Stripe',
    matchPercent: 61,
    footerText: 'Started 3 days ago',
  ),
  RoadmapListItem(
    roadmap: Roadmap(
      id: '2',
      analysisId: '2',
      title: 'Frontend Developer',
      description: 'Polish frontend fundamentals.',
      estimatedDuration: '8 weeks',
      steps: _steps('2', total: 8, done: 8),
    ),
    company: 'Notion',
    matchPercent: 78,
    footerText: 'Completed 2 weeks ago',
  ),
  RoadmapListItem(
    roadmap: Roadmap(
      id: '3',
      analysisId: '3',
      title: 'Full Stack Engineer',
      description: 'Build backend and DevOps skills.',
      estimatedDuration: '8 weeks',
      steps: _steps('3', total: 8, done: 0),
    ),
    company: 'Airbnb',
    matchPercent: 54,
    footerText: 'Analyzed 1 week ago',
  ),
];
