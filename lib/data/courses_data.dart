import 'dart:ui';

import 'package:course_app/data/categories.dart';
import 'package:course_app/models/course.dart';
import 'package:course_app/models/lesson.dart';

final List<Course> coursesData = [
  Course(
    name: 'Product Design v1.0',
    description:
        'Learn design principles, typography, and layout by building clean mobile interfaces.',
    byPersonName: 'Robertson Connie',
    price: 190,
    createdAt: DateTime(2025, 3, 12),
    iconImage: 'assets/illustrations/11.png',
    categories: [Categories.design, Categories.visualIdentity],
    followers: 1840,
    mainColor: Color(0xffffe7ee),
    lessons: [
      Lesson(
        name: 'Intro to Visual Hierarchy',
        duration: const Duration(minutes: 18),
        previewImgVideo: 'assets/illustrations/9.png',
        progress: const Duration(minutes: 18),
      ),
      Lesson(
        name: 'Color and Contrast Basics',
        duration: const Duration(minutes: 24),
        previewImgVideo: 'assets/illustrations/10.png',
        progress: const Duration(minutes: 24),
      ),
      Lesson(
        name: 'Spacing System for Apps',
        duration: const Duration(minutes: 20),
        previewImgVideo: 'assets/illustrations/12.png',
        progress: const Duration(minutes: 8),
      ),
      Lesson(
        name: 'Create Your First Screen',
        duration: const Duration(minutes: 35),
        previewImgVideo: 'assets/illustrations/15.png',
        isLocked: true,
      ),
      Lesson(
        name: 'Shortcuts',
        duration: const Duration(hours: 1, minutes: 35),
        previewImgVideo: 'assets/illustrations/15.png',
        isLocked: true,
      ),
    ],
  ),
  Course(
    name: 'Flutter development',
    description:
        'Build your first cross-platform app with widgets, state management, and navigation.',
    byPersonName: 'Nguyen Shane',
    price: 190,
    createdAt: DateTime(2025, 7, 6),
    iconImage: 'assets/illustrations/12.png',
    categories: [Categories.coding],
    followers: 2675,
    lessons: [
      Lesson(
        name: 'Setting Up Flutter',
        duration: const Duration(minutes: 16),
        previewImgVideo: 'assets/illustrations/11.png',
        progress: const Duration(minutes: 16),
      ),
      Lesson(
        name: 'Understanding Widgets',
        duration: const Duration(minutes: 28),
        previewImgVideo: 'assets/illustrations/15.png',
        progress: const Duration(minutes: 14),
        isFavorite: true,
      ),
      Lesson(
        name: 'Layouts and Responsive UI',
        duration: const Duration(minutes: 32),
        previewImgVideo: 'assets/illustrations/10.png',
      ),
      Lesson(
        name: 'Navigation and Routing',
        duration: const Duration(minutes: 30),
        previewImgVideo: 'assets/illustrations/9.png',
        isLocked: true,
      ),
    ],
  ),
  Course(
    name: 'Visual Design',
    description:
        'Explore sketching, color blocking, and composition to create engaging illustrations.',
    byPersonName: 'Bert Pullman',
    price: 24.99,
    createdAt: DateTime(2024, 11, 21),
    iconImage: 'assets/illustrations/10.png',
    categories: [Categories.design, Categories.painting],
    followers: 1332,
    lessons: [
      Lesson(
        name: 'Choosing Brushes and Canvas',
        duration: const Duration(minutes: 15),
        previewImgVideo: 'assets/illustrations/12.png',
        progress: const Duration(minutes: 15),
      ),
      Lesson(
        name: 'Sketching Characters',
        duration: const Duration(minutes: 26),
        previewImgVideo: 'assets/illustrations/11.png',
      ),
      Lesson(
        name: 'Shading and Highlights',
        duration: const Duration(minutes: 24),
        previewImgVideo: 'assets/illustrations/15.png',
        isFavorite: true,
      ),
      Lesson(
        name: 'Final Artwork Export',
        duration: const Duration(minutes: 18),
        previewImgVideo: 'assets/illustrations/9.png',
        isLocked: true,
      ),
    ],
  ),
  Course(
    name: 'Spoken English Essentials',
    description:
        'Improve daily conversation, listening skills, and pronunciation with guided exercises.',
    byPersonName: 'Liam Patel',
    price: 19.99,
    createdAt: DateTime(2026, 1, 9),
    iconImage: 'assets/illustrations/9.png',
    categories: [Categories.music],
    followers: 942,
    lessons: [
      Lesson(
        name: 'Greetings and Introductions',
        duration: const Duration(minutes: 14),
        previewImgVideo: 'assets/illustrations/10.png',
        progress: const Duration(minutes: 14),
      ),
      Lesson(
        name: 'Asking Everyday Questions',
        duration: const Duration(minutes: 22),
        previewImgVideo: 'assets/illustrations/11.png',
        progress: const Duration(minutes: 10),
      ),
      Lesson(
        name: 'Listening Practice',
        duration: const Duration(minutes: 19),
        previewImgVideo: 'assets/illustrations/12.png',
      ),
      Lesson(
        name: 'Pronunciation Drills',
        duration: const Duration(minutes: 20),
        previewImgVideo: 'assets/illustrations/15.png',
        isLocked: true,
      ),
    ],
  ),
];
