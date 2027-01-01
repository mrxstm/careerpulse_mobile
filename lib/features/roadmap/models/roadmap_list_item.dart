import 'package:careerpulse_mobile/features/roadmap/models/roadmap.dart';

/// What one card on the Roadmaps list needs: the roadmap plus details
/// that come from the analysis / job description.
class RoadmapListItem {
  const RoadmapListItem({
    required this.roadmap,
    required this.company,
    required this.matchPercent,
    required this.footerText,
  });

  final Roadmap roadmap;
  final String company;
  final int matchPercent;
  final String footerText;
}
