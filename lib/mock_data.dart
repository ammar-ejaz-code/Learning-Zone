import 'model_class/question_class.dart';

class MockData {
  MockData._();

  static const courses = <MockCourse>[
    MockCourse(
      id: 'dart',
      title: 'Dart Programming',
      imageAsset: 'assets/exdart.png',
      stages: ['Easy', 'Medium', 'Hard'],
      progress: 0.7,
      isAvailable: true,
    ),
    MockCourse(
      id: 'flutter',
      title: 'Flutter Concepts',
      imageAsset: 'assets/exflutter.png',
      stages: ['Easy', 'Medium', 'Hard'],
      progress: 0.45,
      isAvailable: true,
    ),
    MockCourse(
      id: 'flutter_charts',
      title: 'Flutter Charts',
      imageAsset: 'assets/exflutterch.png',
      stages: ['Easy', 'Medium', 'Hard'],
      progress: 0.2,
      isAvailable: true,
    ),
    MockCourse(
      id: 'state_management',
      title: 'State Management',
      imageAsset: 'assets/exstate.png',
      stages: ['Easy', 'Medium', 'Hard'],
      progress: 0.1,
      isAvailable: true,
    ),
  ];

  static final dailyQuizQuestions = <Question>[
    Question(
      text:
          'Which keyword declares a variable whose value cannot be reassigned?',
      options: ['final', 'var', 'dynamic', 'late'],
      correctIndex: 0,
    ),
    Question(
      text: 'Which widget arranges its children vertically in Flutter?',
      options: ['Row', 'Column', 'Stack', 'Wrap'],
      correctIndex: 1,
    ),
    Question(
      text: 'What does setState do in a StatefulWidget?',
      options: [
        'Rebuilds the widget with updated state',
        'Creates a new route',
        'Loads an asset',
        'Disposes the widget',
      ],
      correctIndex: 0,
    ),
  ];

  static final Map<String, List<Question>> finalQuizQuestions = {
    'dart': [
      Question(
        text: 'Which Dart collection stores unique values?',
        options: ['List', 'Set', 'Map', 'Queue'],
        correctIndex: 1,
      ),
      Question(
        text: 'Which symbol is used for Dart’s null-aware access?',
        options: ['?.', '!!', '=>', '::'],
        correctIndex: 0,
      ),
    ],
    'flutter': [
      Question(
        text: 'Which widget is used when a screen needs mutable state?',
        options: ['StatelessWidget', 'StatefulWidget', 'Builder', 'Container'],
        correctIndex: 1,
      ),
      Question(
        text:
            'Which widget provides vertical scrolling for a list of children?',
        options: ['Column', 'ListView', 'Row', 'Align'],
        correctIndex: 1,
      ),
    ],
    'flutter_charts': [
      Question(
        text: 'What is a common purpose of a chart in an app?',
        options: [
          'Visualizing data',
          'Managing routes',
          'Handling user authentication',
          'Building layouts',
        ],
        correctIndex: 0,
      ),
      Question(
        text:
            'Which chart is commonly used to compare values across categories?',
        options: ['Bar chart', 'Tree chart', 'Route chart', 'Widget chart'],
        correctIndex: 0,
      ),
    ],
    'state_management': [
      Question(
        text: 'What problem does state management help solve?',
        options: [
          'Sharing and updating app state',
          'Compressing image files',
          'Creating app icons',
          'Managing device brightness',
        ],
        correctIndex: 0,
      ),
      Question(
        text:
            'Which package is already included for state management in this project?',
        options: ['provider', 'bloc', 'redux', 'get_it'],
        correctIndex: 0,
      ),
    ],
  };

  static const progress = <MockCourseProgress>[
    MockCourseProgress(courseId: 'dart', completedStages: 2, totalStages: 4),
    MockCourseProgress(courseId: 'flutter', completedStages: 1, totalStages: 4),
    MockCourseProgress(
      courseId: 'flutter_charts',
      completedStages: 1,
      totalStages: 4,
    ),
    MockCourseProgress(
      courseId: 'state_management',
      completedStages: 0,
      totalStages: 4,
    ),
  ];

  static const certificates = <MockCertificate>[
    MockCertificate(
      title: 'Dart Programming: Beginner',
      issuedOn: '2026-06-15',
    ),
    MockCertificate(
      title: 'Flutter Fundamentals',
      issuedOn: '2026-08-02',
    ),
  ];

  static const exploreCarouselAssets = <String>[
    'assets/sc1.png',
    'assets/sc2.png',
    'assets/sc3.png',
  ];

  static const comingSoonTopics = <String>['Firebase'];
}

class MockCourse {
  const MockCourse({
    required this.id,
    required this.title,
    required this.imageAsset,
    required this.stages,
    required this.progress,
    required this.isAvailable,
  });

  final String id;
  final String title;
  final String imageAsset;
  final List<String> stages;
  final double progress;
  final bool isAvailable;
}

class MockCourseProgress {
  const MockCourseProgress({
    required this.courseId,
    required this.completedStages,
    required this.totalStages,
  });

  final String courseId;
  final int completedStages;
  final int totalStages;
}

class MockCertificate {
  const MockCertificate({required this.title, required this.issuedOn});

  final String title;
  final String issuedOn;
}
