enum RoadmapStatus {
  inProgress('IN PROGRESS', 'Continue'),
  completed('COMPLETED', 'View Details'),
  notStarted('NOT STARTED', 'Start Roadmap');

  const RoadmapStatus(this.label, this.cta);

  final String label; // text on the chip
  final String cta;
}
