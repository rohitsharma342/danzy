import 'lesson_model.dart';

class UserModel {
  String name;
  String email;
  String avatarUrl;
  DifficultyLevel skillLevel;
  List<YogaStyle> preferredStyles;
  bool pushNotifications;
  bool inAppNotifications;
  int completedLessons;
  int totalMinutesPracticed;
  int currentStreak;

  UserModel({
    required this.name,
    required this.email,
    this.avatarUrl = '',
    this.skillLevel = DifficultyLevel.beginner,
    this.preferredStyles = const [],
    this.pushNotifications = true,
    this.inAppNotifications = true,
    this.completedLessons = 0,
    this.totalMinutesPracticed = 0,
    this.currentStreak = 0,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? avatarUrl,
    DifficultyLevel? skillLevel,
    List<YogaStyle>? preferredStyles,
    bool? pushNotifications,
    bool? inAppNotifications,
    int? completedLessons,
    int? totalMinutesPracticed,
    int? currentStreak,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      skillLevel: skillLevel ?? this.skillLevel,
      preferredStyles: preferredStyles ?? this.preferredStyles,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      inAppNotifications: inAppNotifications ?? this.inAppNotifications,
      completedLessons: completedLessons ?? this.completedLessons,
      totalMinutesPracticed: totalMinutesPracticed ?? this.totalMinutesPracticed,
      currentStreak: currentStreak ?? this.currentStreak,
    );
  }
}