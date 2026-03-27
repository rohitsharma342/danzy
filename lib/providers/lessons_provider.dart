import 'package:flutter/foundation.dart';
import '../data/static_data.dart';
import '../models/lesson_model.dart';

class LessonsProvider with ChangeNotifier {
  List<LessonModel> _lessons = [];
  String _searchQuery = '';
  DifficultyLevel? _difficultyFilter;
  YogaStyle? _styleFilter;
  int? _maxDuration;
  String _selectedCategory = 'All';

  LessonsProvider() {
    _lessons = StaticData.lessons;
  }

  List<LessonModel> get allLessons => _lessons;

  List<LessonModel> get filteredLessons {
    return _lessons.where((lesson) {
      final matchesSearch = _searchQuery.isEmpty ||
          lesson.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          lesson.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          lesson.instructor.toLowerCase().contains(_searchQuery.toLowerCase());

      final matchesDifficulty =
          _difficultyFilter == null || lesson.difficulty == _difficultyFilter;

      final matchesStyle = _styleFilter == null || lesson.style == _styleFilter;

      final matchesDuration =
          _maxDuration == null || lesson.durationMinutes <= _maxDuration!;

      final matchesCategory = _selectedCategory == 'All' ||
          (_selectedCategory == 'Beginner' &&
              lesson.difficulty == DifficultyLevel.beginner) ||
          (_selectedCategory == 'Intermediate' &&
              lesson.difficulty == DifficultyLevel.intermediate) ||
          (_selectedCategory == 'Advanced' &&
              lesson.difficulty == DifficultyLevel.advanced) ||
          (_selectedCategory == lesson.styleText);

      return matchesSearch &&
          matchesDifficulty &&
          matchesStyle &&
          matchesDuration &&
          matchesCategory;
    }).toList();
  }

  List<LessonModel> get trendingLessons =>
      _lessons.where((lesson) => lesson.isTrending).toList();

  List<LessonModel> get completedLessons =>
      _lessons.where((lesson) => lesson.isCompleted).toList();

  int get totalCompletedMinutes => completedLessons.fold(
      0, (sum, lesson) => sum + lesson.durationMinutes);

  String get searchQuery => _searchQuery;
  DifficultyLevel? get difficultyFilter => _difficultyFilter;
  YogaStyle? get styleFilter => _styleFilter;
  int? get maxDuration => _maxDuration;
  String get selectedCategory => _selectedCategory;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setDifficultyFilter(DifficultyLevel? difficulty) {
    _difficultyFilter = difficulty;
    notifyListeners();
  }

  void setStyleFilter(YogaStyle? style) {
    _styleFilter = style;
    notifyListeners();
  }

  void setMaxDuration(int? duration) {
    _maxDuration = duration;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void clearFilters() {
    _difficultyFilter = null;
    _styleFilter = null;
    _maxDuration = null;
    _selectedCategory = 'All';
    _searchQuery = '';
    notifyListeners();
  }

  void markAsCompleted(String lessonId) {
    final index = _lessons.indexWhere((l) => l.id == lessonId);
    if (index != -1) {
      _lessons[index] = _lessons[index].copyWith(isCompleted: true);
      notifyListeners();
    }
  }

  void startDownload(String lessonId) {
    final index = _lessons.indexWhere((l) => l.id == lessonId);
    if (index != -1) {
      _simulateDownload(lessonId);
    }
  }

  void _simulateDownload(String lessonId) async {
    final index = _lessons.indexWhere((l) => l.id == lessonId);
    if (index == -1) return;

    for (double progress = 0.0; progress <= 1.0; progress += 0.1) {
      await Future.delayed(const Duration(milliseconds: 300));
      _lessons[index] = _lessons[index].copyWith(downloadProgress: progress);
      notifyListeners();
    }

    _lessons[index] = _lessons[index].copyWith(
      isDownloaded: true,
      downloadProgress: 1.0,
    );
    notifyListeners();
  }

  LessonModel? getLessonById(String id) {
    try {
      return _lessons.firstWhere((l) => l.id == id);
    } catch (e) {
      return null;
    }
  }
}