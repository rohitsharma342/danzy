enum DifficultyLevel { beginner, intermediate, advanced }

enum YogaStyle { hatha, vinyasa, yin, power, restorative, ashtanga }

class LessonModel {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String videoUrl;
  final DifficultyLevel difficulty;
  final YogaStyle style;
  final int durationMinutes;
  final String instructor;
  final List<String> benefits;
  final bool isTrending;
  bool isCompleted;
  bool isDownloaded;
  double downloadProgress;

  LessonModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.difficulty,
    required this.style,
    required this.durationMinutes,
    required this.instructor,
    required this.benefits,
    this.isTrending = false,
    this.isCompleted = false,
    this.isDownloaded = false,
    this.downloadProgress = 0.0,
  });

  String get difficultyText {
    switch (difficulty) {
      case DifficultyLevel.beginner:
        return 'Beginner';
      case DifficultyLevel.intermediate:
        return 'Intermediate';
      case DifficultyLevel.advanced:
        return 'Advanced';
    }
  }

  String get styleText {
    switch (style) {
      case YogaStyle.hatha:
        return 'Hatha';
      case YogaStyle.vinyasa:
        return 'Vinyasa';
      case YogaStyle.yin:
        return 'Yin';
      case YogaStyle.power:
        return 'Power';
      case YogaStyle.restorative:
        return 'Restorative';
      case YogaStyle.ashtanga:
        return 'Ashtanga';
    }
  }

  String get formattedDuration {
    if (durationMinutes >= 60) {
      final hours = durationMinutes ~/ 60;
      final mins = durationMinutes % 60;
      return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
    }
    return '${durationMinutes}m';
  }

  LessonModel copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    String? videoUrl,
    DifficultyLevel? difficulty,
    YogaStyle? style,
    int? durationMinutes,
    String? instructor,
    List<String>? benefits,
    bool? isTrending,
    bool? isCompleted,
    bool? isDownloaded,
    double? downloadProgress,
  }) {
    return LessonModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      difficulty: difficulty ?? this.difficulty,
      style: style ?? this.style,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      instructor: instructor ?? this.instructor,
      benefits: benefits ?? this.benefits,
      isTrending: isTrending ?? this.isTrending,
      isCompleted: isCompleted ?? this.isCompleted,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      downloadProgress: downloadProgress ?? this.downloadProgress,
    );
  }
}