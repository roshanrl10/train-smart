class SkillStep {
  final int stepNumber;
  final String description;
  final String imageUrl;
  final String keyLandmark;

  const SkillStep({
    required this.stepNumber,
    required this.description,
    required this.imageUrl,
    required this.keyLandmark,
  });
}

class Skill {
  final String id;
  final String title;
  final String category;
  final String description;
  final String videoUrl;
  final String thumbnailUrl;
  final List<SkillStep> steps;
  final String difficulty;
  final String cvTrackingLogic;
  final String? level;
  final int? curriculumStep;
  final List<String>? prerequisites;

  const Skill({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.steps,
    required this.difficulty,
    required this.cvTrackingLogic,
    this.level,
    this.curriculumStep,
    this.prerequisites,
  });
}
