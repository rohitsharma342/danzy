import 'package:flutter/foundation.dart';
import '../models/lesson_model.dart';

class FavoritesProvider with ChangeNotifier {
  final List<String> _favoriteIds = [];
  String _searchQuery = '';

  List<String> get favoriteIds => _favoriteIds;
  String get searchQuery => _searchQuery;

  bool isFavorite(String lessonId) => _favoriteIds.contains(lessonId);

  void toggleFavorite(String lessonId) {
    if (_favoriteIds.contains(lessonId)) {
      _favoriteIds.remove(lessonId);
    } else {
      _favoriteIds.add(lessonId);
    }
    notifyListeners();
  }

  void removeFavorite(String lessonId) {
    _favoriteIds.remove(lessonId);
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<LessonModel> filterFavorites(List<LessonModel> allLessons) {
    return allLessons.where((lesson) {
      final isFav = _favoriteIds.contains(lesson.id);
      final matchesSearch = _searchQuery.isEmpty ||
          lesson.title.toLowerCase().contains(_searchQuery.toLowerCase());
      return isFav && matchesSearch;
    }).toList();
  }
}