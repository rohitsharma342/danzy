import '../models/lesson_model.dart';
import '../models/user_model.dart';

class StaticData {
  static List<LessonModel> get lessons => [
        LessonModel(
          id: '1',
          title: 'Morning Sun Salutation',
          description:
              'Start your day with this energizing sequence of sun salutations. This practice will help you wake up your body, increase flexibility, and set a positive intention for the day ahead. Perfect for beginners looking to establish a morning routine.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
          difficulty: DifficultyLevel.beginner,
          style: YogaStyle.hatha,
          durationMinutes: 20,
          instructor: 'Sarah Johnson',
          benefits: [
            'Increases flexibility',
            'Boosts energy',
            'Improves posture',
            'Reduces stress'
          ],
          isTrending: true,
        ),
        LessonModel(
          id: '2',
          title: 'Gentle Evening Flow',
          description:
              'Wind down after a long day with this gentle, restorative flow. This practice focuses on releasing tension from the body and calming the mind. Ideal for those seeking relaxation before bedtime.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
          difficulty: DifficultyLevel.beginner,
          style: YogaStyle.yin,
          durationMinutes: 30,
          instructor: 'Emma Williams',
          benefits: [
            'Promotes relaxation',
            'Improves sleep quality',
            'Releases tension',
            'Calms the mind'
          ],
          isTrending: true,
        ),
        LessonModel(
          id: '3',
          title: 'Power Vinyasa Flow',
          description:
              'Challenge yourself with this dynamic vinyasa flow that builds strength and endurance. This intermediate-level practice links breath with movement for a powerful, sweat-inducing session.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1575052814086-f385e2e2ad1b?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
          difficulty: DifficultyLevel.intermediate,
          style: YogaStyle.vinyasa,
          durationMinutes: 45,
          instructor: 'Michael Chen',
          benefits: [
            'Builds strength',
            'Increases endurance',
            'Improves coordination',
            'Burns calories'
          ],
          isTrending: false,
        ),
        LessonModel(
          id: '4',
          title: 'Deep Stretch & Restore',
          description:
              'A slow-paced practice focusing on deep stretches held for extended periods. This class targets connective tissues and helps improve flexibility while promoting deep relaxation.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1552196563-55cd4e45efb3?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
          difficulty: DifficultyLevel.beginner,
          style: YogaStyle.restorative,
          durationMinutes: 40,
          instructor: 'Lisa Park',
          benefits: [
            'Deep tissue release',
            'Improves flexibility',
            'Reduces anxiety',
            'Enhances recovery'
          ],
          isTrending: true,
        ),
        LessonModel(
          id: '5',
          title: 'Core Strength Builder',
          description:
              'Strengthen your core with this targeted practice focusing on abdominal muscles, obliques, and lower back. Build a strong foundation for more advanced poses.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
          difficulty: DifficultyLevel.intermediate,
          style: YogaStyle.power,
          durationMinutes: 25,
          instructor: 'David Miller',
          benefits: [
            'Strengthens core',
            'Improves balance',
            'Supports spine health',
            'Enhances stability'
          ],
          isTrending: false,
        ),
        LessonModel(
          id: '6',
          title: 'Ashtanga Primary Series',
          description:
              'A traditional Ashtanga practice following the primary series. This challenging class is for experienced practitioners looking for a disciplined, structured practice.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1599901860904-17e6ed7083a0?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
          difficulty: DifficultyLevel.advanced,
          style: YogaStyle.ashtanga,
          durationMinutes: 90,
          instructor: 'Raj Patel',
          benefits: [
            'Full body workout',
            'Builds discipline',
            'Increases stamina',
            'Deepens practice'
          ],
          isTrending: false,
        ),
        LessonModel(
          id: '7',
          title: 'Mindful Breathing',
          description:
              'Learn essential pranayama techniques to control your breath and calm your nervous system. This gentle practice is perfect for stress relief and meditation preparation.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1593811167562-9cef47bfc4d7?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4',
          difficulty: DifficultyLevel.beginner,
          style: YogaStyle.hatha,
          durationMinutes: 15,
          instructor: 'Maya Singh',
          benefits: [
            'Reduces stress',
            'Improves focus',
            'Enhances lung capacity',
            'Promotes mindfulness'
          ],
          isTrending: true,
        ),
        LessonModel(
          id: '8',
          title: 'Hip Opening Journey',
          description:
              'Release tension stored in your hips with this focused practice. Great for those who sit for long periods or want to improve lower body flexibility.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1510894347713-fc3ed6fdf539?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4',
          difficulty: DifficultyLevel.intermediate,
          style: YogaStyle.yin,
          durationMinutes: 35,
          instructor: 'Jennifer Adams',
          benefits: [
            'Opens hip flexors',
            'Releases emotional tension',
            'Improves mobility',
            'Relieves lower back pain'
          ],
          isTrending: false,
        ),
        LessonModel(
          id: '9',
          title: 'Balance & Focus',
          description:
              'Improve your balance and concentration with this standing pose sequence. Challenge yourself with tree pose, warrior III, and other balancing asanas.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1508672019048-805c876b67e2?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/SubaruOutbackOnStreetAndDirt.mp4',
          difficulty: DifficultyLevel.intermediate,
          style: YogaStyle.hatha,
          durationMinutes: 30,
          instructor: 'Chris Thompson',
          benefits: [
            'Improves balance',
            'Increases focus',
            'Strengthens legs',
            'Builds confidence'
          ],
          isTrending: false,
        ),
        LessonModel(
          id: '10',
          title: 'Advanced Inversions',
          description:
              'Take your practice to new heights with headstands, handstands, and forearm stands. This advanced class breaks down inversions step by step.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4',
          difficulty: DifficultyLevel.advanced,
          style: YogaStyle.power,
          durationMinutes: 50,
          instructor: 'Alex Rivera',
          benefits: [
            'Builds arm strength',
            'Improves circulation',
            'Overcomes fear',
            'Enhances proprioception'
          ],
          isTrending: true,
        ),
        LessonModel(
          id: '11',
          title: 'Yoga for Back Pain',
          description:
              'Gentle stretches and strengthening exercises designed to alleviate back pain and improve spinal health. Suitable for all levels.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1603988363607-e1e4a66962c6?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/VolkswagenGTIReview.mp4',
          difficulty: DifficultyLevel.beginner,
          style: YogaStyle.restorative,
          durationMinutes: 25,
          instructor: 'Dr. Karen White',
          benefits: [
            'Relieves back pain',
            'Strengthens back muscles',
            'Improves posture',
            'Increases mobility'
          ],
          isTrending: false,
        ),
        LessonModel(
          id: '12',
          title: 'Dynamic Flow Fusion',
          description:
              'A creative fusion of vinyasa flow with elements of dance and martial arts. Express yourself through movement in this unique, energizing practice.',
          thumbnailUrl:
              'https://images.unsplash.com/photo-1549576490-b0b4831ef60a?w=800',
          videoUrl:
              'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/WeAreGoingOnBullrun.mp4',
          difficulty: DifficultyLevel.advanced,
          style: YogaStyle.vinyasa,
          durationMinutes: 55,
          instructor: 'Zoe Martinez',
          benefits: [
            'Full body workout',
            'Enhances creativity',
            'Improves rhythm',
            'Boosts energy'
          ],
          isTrending: true,
        ),
      ];

  static UserModel get defaultUser => UserModel(
        name: 'Yoga Enthusiast',
        email: 'user@danzy.com',
        avatarUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200',
        skillLevel: DifficultyLevel.beginner,
        preferredStyles: [YogaStyle.hatha, YogaStyle.vinyasa],
        pushNotifications: true,
        inAppNotifications: true,
        completedLessons: 5,
        totalMinutesPracticed: 120,
        currentStreak: 3,
      );
}