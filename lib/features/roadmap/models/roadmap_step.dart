class RoadmapStep {
  const RoadmapStep({
    required this.id,
    required this.roadmapId,
    required this.stepOrder,
    required this.estimatedDuration,
    required this.completed,
  });

  final String id;
  final String roadmapId;
  final int stepOrder;
  final String estimatedDuration;
  final bool completed;
}
