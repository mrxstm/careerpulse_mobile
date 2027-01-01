import 'package:careerpulse_mobile/features/roadmap/models/roadmap_status.dart';
import 'package:careerpulse_mobile/features/roadmap/models/roadmap_step.dart';

class Roadmap {
  const Roadmap({
    required this.id,
    required this.analysisId,
    required this.title,
    required this.description,
    required this.estimatedDuration,
    required this.steps,
  });

  final String id;
  final String analysisId;
  final String title;
  final String description;
  final String estimatedDuration;
  final List<RoadmapStep> steps;

  int get completedSteps => steps.where((step) => step.completed).length;

  double get progress {
    if (steps.isEmpty) return 0;
    return completedSteps / steps.length;
  }

  RoadmapStatus get status {
    if (completedSteps == 0) return RoadmapStatus.notStarted;
    if (completedSteps == steps.length) return RoadmapStatus.completed;
    return RoadmapStatus.inProgress;
  }
}