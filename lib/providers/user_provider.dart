import 'package:flutter/foundation.dart';
import '../data/static_data.dart';
import '../models/lesson_model.dart';
import '../models/user_model.dart';

class UserProvider with ChangeNotifier {
  UserModel _user = StaticData.defaultUser;
  bool _isFirstTime = true;

  UserModel get user => _user;
  bool get isFirstTime => _isFirstTime;

  void updateUser({
    String? name,
    String? email,
    DifficultyLevel? skillLevel,
    List<YogaStyle>? preferredStyles,
    bool? pushNotifications,
    bool? inAppNotifications,
  }) {
    _user = _user.copyWith(
      name: name,
      email: email,
      skillLevel: skillLevel,
      preferredStyles: preferredStyles,
      pushNotifications: pushNotifications,
      inAppNotifications: inAppNotifications,
    );
    notifyListeners();
  }

  void completeLesson(int durationMinutes) {
    _user = _user.copyWith(
      completedLessons: _user.completedLessons + 1,
      totalMinutesPracticed: _user.totalMinutesPracticed + durationMinutes,
    );
    notifyListeners();
  }

  void incrementStreak() {
    _user = _user.copyWith(currentStreak: _user.currentStreak + 1);
    notifyListeners();
  }

  void setFirstTimeComplete() {
    _isFirstTime = false;
    notifyListeners();
  }

  void logout() {
    _user = StaticData.defaultUser;
    _isFirstTime = true;
    notifyListeners();
  }

  String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? validateName(String? name) {
    if (name == null || name.isEmpty) {
      return 'Name is required';
    }
    if (name.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }
}