import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../config/app_colors.dart';
import '../models/lesson_model.dart';
import '../providers/favorites_provider.dart';
import '../providers/lessons_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/category_tabs.dart';
import '../widgets/lesson_card.dart';
import '../widgets/progress_card.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/trending_carousel.dart';
import 'favorites_screen.dart';
import 'lesson_detail_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  bool _showOnboarding = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      if (userProvider.isFirstTime) {
        _showOnboardingDialog();
      }
    });
  }

  void _showOnboardingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _OnboardingDialog(
        onComplete: () {
          Provider.of<UserProvider>(context, listen: false)
              .setFirstTimeComplete();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _FilterModal(),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildDashboard();
      case 1:
        return const FavoritesScreen(showBackButton: false);
      case 2:
        return const ProfileScreen(showBackButton: false);
      default:
        return _buildDashboard();
    }
  }

  Widget _buildDashboard() {
    return Consumer2<LessonsProvider, UserProvider>(
      builder: (context, lessonsProvider, userProvider, child) {
        final trendingLessons = lessonsProvider.trendingLessons;
        final filteredLessons = lessonsProvider.filteredLessons;

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async {
            await Future.delayed(const Duration(seconds: 1));
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: SearchBarWidget(
                              onChanged: (query) {
                                lessonsProvider.setSearchQuery(query);
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          _FilterButton(onTap: _showFilterModal),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ProgressCard(user: userProvider.user),
                      const SizedBox(height: 24),
                      if (trendingLessons.isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Trending Now 🔥',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'See All',
                                style: TextStyle(color: AppColors.primary),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TrendingCarousel(
                          lessons: trendingLessons,
                          onLessonTap: (lesson) => _navigateToDetail(lesson),
                        ),
                        const SizedBox(height: 24),
                      ],
                      CategoryTabs(
                        selectedCategory: lessonsProvider.selectedCategory,
                        onCategorySelected: (category) {
                          lessonsProvider.setSelectedCategory(category);
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
              if (filteredLessons.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 80,
                          color: AppColors.textHint.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No lessons found',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try adjusting your filters',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        OutlinedButton(
                          onPressed: () => lessonsProvider.clearFilters(),
                          child: const Text('Clear Filters'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: AnimationLimiter(
                    child: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final lesson = filteredLessons[index];
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: const Duration(milliseconds: 375),
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: LessonCard(
                                    lesson: lesson,
                                    onTap: () => _navigateToDetail(lesson),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        childCount: filteredLessons.length,
                      ),
                    ),
                  ),
                ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
        );
      },
    );
  }

  void _navigateToDetail(LessonModel lesson) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => LessonDetailScreen(lesson: lesson),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _currentIndex == 0
          ? AppBar(
              backgroundColor: AppColors.background,
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primaryLight, AppColors.primary],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.self_improvement,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text('Danzy'),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    setState(() => _currentIndex = 1);
                  },
                  icon: const Icon(Icons.favorite_border),
                ),
                const SizedBox(width: 8),
              ],
            )
          : null,
      body: _buildBody(),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  final VoidCallback onTap;

  const _FilterButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceLight,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceVariant),
          ),
          child: const Icon(
            Icons.tune,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _FilterModal extends StatefulWidget {
  const _FilterModal();

  @override
  State<_FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<_FilterModal> {
  DifficultyLevel? _selectedDifficulty;
  YogaStyle? _selectedStyle;
  int? _selectedDuration;

  final List<int> _durations = [15, 30, 45, 60, 90];

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<LessonsProvider>(context, listen: false);
    _selectedDifficulty = provider.difficultyFilter;
    _selectedStyle = provider.styleFilter;
    _selectedDuration = provider.maxDuration;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filters',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedDifficulty = null;
                    _selectedStyle = null;
                    _selectedDuration = null;
                  });
                },
                child: const Text('Reset'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Difficulty',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: DifficultyLevel.values.map((level) {
              final isSelected = _selectedDifficulty == level;
              return ChoiceChip(
                label: Text(level.name.substring(0, 1).toUpperCase() +
                    level.name.substring(1)),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedDifficulty = selected ? level : null;
                  });
                },
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceLight,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text(
            'Style',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: YogaStyle.values.map((style) {
              final isSelected = _selectedStyle == style;
              return ChoiceChip(
                label: Text(style.name.substring(0, 1).toUpperCase() +
                    style.name.substring(1)),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedStyle = selected ? style : null;
                  });
                },
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceLight,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text(
            'Max Duration',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: _durations.map((duration) {
              final isSelected = _selectedDuration == duration;
              return ChoiceChip(
                label: Text('${duration}m'),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    _selectedDuration = selected ? duration : null;
                  });
                },
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceLight,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final provider =
                    Provider.of<LessonsProvider>(context, listen: false);
                provider.setDifficultyFilter(_selectedDifficulty);
                provider.setStyleFilter(_selectedStyle);
                provider.setMaxDuration(_selectedDuration);
                Navigator.pop(context);
              },
              child: const Text('Apply Filters'),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _OnboardingDialog extends StatefulWidget {
  final VoidCallback onComplete;

  const _OnboardingDialog({required this.onComplete});

  @override
  State<_OnboardingDialog> createState() => _OnboardingDialogState();
}

class _OnboardingDialogState extends State<_OnboardingDialog> {
  DifficultyLevel _selectedLevel = DifficultyLevel.beginner;
  final Set<YogaStyle> _selectedStyles = {};

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryLight, AppColors.primary],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.waving_hand,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome to Danzy!',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Let\'s personalize your experience',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Text(
                'What\'s your yoga experience?',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              ...DifficultyLevel.values.map((level) {
                return RadioListTile<DifficultyLevel>(
                  title: Text(
                    level.name.substring(0, 1).toUpperCase() +
                        level.name.substring(1),
                  ),
                  value: level,
                  groupValue: _selectedLevel,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedLevel = value);
                    }
                  },
                  activeColor: AppColors.primary,
                  contentPadding: EdgeInsets.zero,
                );
              }),
              const SizedBox(height: 20),
              Text(
                'Preferred yoga styles',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: YogaStyle.values.map((style) {
                  final isSelected = _selectedStyles.contains(style);
                  return FilterChip(
                    label: Text(
                      style.name.substring(0, 1).toUpperCase() +
                          style.name.substring(1),
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedStyles.add(style);
                        } else {
                          _selectedStyles.remove(style);
                        }
                      });
                    },
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surfaceLight,
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textSecondary,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final userProvider =
                        Provider.of<UserProvider>(context, listen: false);
                    userProvider.updateUser(
                      skillLevel: _selectedLevel,
                      preferredStyles: _selectedStyles.toList(),
                    );
                    widget.onComplete();
                  },
                  child: const Text('Get Started'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}