import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FlutterFinalQuiz extends StatefulWidget {
  const FlutterFinalQuiz({super.key});

  @override
  State<FlutterFinalQuiz> createState() => _FlutterFinalQuizState();
}

class _FlutterFinalQuizState extends State<FlutterFinalQuiz> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  List<bool?> _userAnswers = List.filled(15, null);
  bool _quizCompleted = false;

  final List<Map<String, dynamic>> _quizQuestions = [
    {
      'question': 'What is Flutter primarily used for?',
      'options': [
        'Backend server development',
        'Building cross-platform mobile, web, and desktop apps',
        'Database management only',
        'Creating operating systems'
      ],
      'correctAnswer': 1,
      'difficulty': 'Easy',
      'explanation': 'Flutter is Google\'s UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase.'
    },
    {
      'question': 'What programming language does Flutter use?',
      'options': [
        'Java',
        'Kotlin',
        'Dart',
        'Swift'
      ],
      'correctAnswer': 2,
      'difficulty': 'Easy',
      'explanation': 'Flutter uses Dart as its primary programming language, which was also developed by Google.'
    },
    {
      'question': 'What is Hot Reload in Flutter?',
      'options': [
        'A feature to restart the entire app',
        'A way to update UI without losing app state',
        'A method to compile native code',
        'A tool for database migration'
      ],
      'correctAnswer': 1,
      'difficulty': 'Easy',
      'explanation': 'Hot Reload allows developers to see changes in code immediately without restarting the entire application.'
    },
    {
      'question': 'What is the main difference between StatefulWidget and StatelessWidget?',
      'options': [
        'StatefulWidget has better performance',
        'StatelessWidget can change its appearance',
        'StatefulWidget can maintain mutable state',
        'StatelessWidget uses more memory'
      ],
      'correctAnswer': 2,
      'difficulty': 'Medium',
      'explanation': 'StatefulWidget can maintain mutable state while StatelessWidget is immutable once built.'
    },
    {
      'question': 'What does BuildContext represent in Flutter?',
      'options': [
        'The current device configuration',
        'A reference to the location of a widget in the widget tree',
        'The application\'s state',
        'The navigation history'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'BuildContext is a handle to the location of a widget in the widget tree and provides access to theme, navigation, and parent widgets.'
    },
    {
      'question': 'What is the purpose of FutureBuilder?',
      'options': [
        'To create future widgets',
        'To build UI based on asynchronous operations',
        'To optimize widget rendering',
        'To manage app state globally'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'FutureBuilder is used to build widgets based on the latest snapshot of interaction with a Future.'
    },
    {
      'question': 'Why might a Column widget cause overflow errors?',
      'options': [
        'Because it can only have 5 children',
        'Because it takes infinite vertical space but has limited screen height',
        'Because it doesn\'t support scrolling',
        'Because it conflicts with Row widgets'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'Column takes infinite vertical space, so if its children exceed available screen height, overflow occurs.'
    },
    {
      'question': 'What is the main advantage of ListView.builder?',
      'options': [
        'It supports only text widgets',
        'It builds all items at once for better performance',
        'It lazily builds items as they become visible',
        'It automatically sorts data'
      ],
      'correctAnswer': 2,
      'difficulty': 'Medium',
      'explanation': 'ListView.builder only builds widgets that are visible on screen, making it efficient for large lists.'
    },
    {
      'question': 'When is initState() called?',
      'options': [
        'Every time the widget rebuilds',
        'When the widget is first inserted into the tree',
        'When the app is minimized',
        'During hot reload'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'initState() is called exactly once when the State object is first created.'
    },
    {
      'question': 'What is the Flutter rendering pipeline?',
      'options': [
        'Widget -> Element -> RenderObject',
        'Element -> Widget -> RenderObject',
        'RenderObject -> Widget -> Element',
        'Widget -> RenderObject -> Element'
      ],
      'correctAnswer': 0,
      'difficulty': 'Hard',
      'explanation': 'Flutter uses a three-layer architecture: Widgets describe UI, Elements manage lifecycle, and RenderObjects handle layout/painting.'
    },
    {
      'question': 'What is InheritedWidget used for?',
      'options': [
        'To inherit styles from parent widgets',
        'To efficiently propagate data down the widget tree',
        'To create animation effects',
        'To handle user gestures'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': 'InheritedWidget allows data to efficiently propagate down the widget tree without passing it manually to every widget.'
    },
    {
      'question': 'What is the difference between Future and Stream?',
      'options': [
        'Future is synchronous, Stream is asynchronous',
        'Future returns multiple values, Stream returns single value',
        'Future returns single value, Stream returns multiple values over time',
        'There is no difference'
      ],
      'correctAnswer': 2,
      'difficulty': 'Hard',
      'explanation': 'Future represents a single asynchronous result, while Stream represents multiple asynchronous events over time.'
    },
    {
      'question': 'What is the purpose of Isolates in Dart/Flutter?',
      'options': [
        'To isolate UI components',
        'To run Dart code in separate memory spaces for concurrency',
        'To isolate error messages',
        'To create independent widget trees'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': 'Isolates are separate memory spaces that run Dart code concurrently, useful for CPU-intensive tasks.'
    },
    {
      'question': 'What is RenderObject responsible for?',
      'options': [
        'Managing widget state',
        'Handling layout, painting, and hit testing',
        'Building the widget tree',
        'Managing app navigation'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': 'RenderObject handles the layout, painting, and hit-testing of widgets in the rendering layer.'
    },
    {
      'question': 'What is the difference between hot reload and hot restart?',
      'options': [
        'Hot reload preserves state, hot restart clears state',
        'Hot restart is faster than hot reload',
        'Hot reload requires app restart, hot restart doesn\'t',
        'There is no difference'
      ],
      'correctAnswer': 0,
      'difficulty': 'Hard',
      'explanation': 'Hot reload preserves app state while updating code, while hot restart clears state and rebuilds the app.'
    },
  ];

  Future<void> _saveQuizResult() async {
  try {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      debugPrint('User is not logged in');
      return;
    }

    await FirebaseFirestore.instance
        .collection('student_results')
        .add({
      'quizId': 'flutter_final',
      'quizTitle': 'Flutter',
      'score': _score,
      'studentId': user.uid,
      'studentName': user.displayName ?? user.email ?? 'Student',
      'timestamp': FieldValue.serverTimestamp(),
      'total': _quizQuestions.length,
    });

    debugPrint('Flutter quiz result saved successfully');
  } catch (e) {
    debugPrint('Error saving Flutter quiz result: $e');
  }
}
  void _answerQuestion(int selectedOption) {
  if (_userAnswers[_currentQuestionIndex] != null) {
    return;
  }

  setState(() {
    bool isCorrect = selectedOption ==
        _quizQuestions[_currentQuestionIndex]['correctAnswer'];

    _userAnswers[_currentQuestionIndex] = isCorrect;

    if (isCorrect) {
      _score++;
    }
  });
}

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _userAnswers = List.filled(_quizQuestions.length, null);
      _quizCompleted = false;
    });
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return Colors.green;
      case 'Medium':
        return Colors.orange;
      case 'Hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF008000),
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'FLUTTER FINAL QUIZ',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: _quizCompleted ? _buildResultsScreen() : _buildQuizScreen(),
        ),
      ),
    );
  }

  Widget _buildQuizScreen() {
    final currentQuestion = _quizQuestions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _quizQuestions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress Bar Card
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey,
                  blurRadius: 4,
                  offset: Offset(2, 2)
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                color: Colors.white,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1}/${_quizQuestions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(currentQuestion['difficulty']).withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      currentQuestion['difficulty'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Question Card
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey,
                  blurRadius: 4,
                  offset: Offset(2, 2)
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.flutter_dash,
                      color: Colors.blue[400],
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      currentQuestion['question'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Options
              ...List.generate(
                (currentQuestion['options'] as List).length,
                    (index) => _buildOptionButton(index, currentQuestion),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Navigation Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF006400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                elevation: 3,
              ),
              child: const Row(
                children: [
                  Icon(Icons.arrow_back),
                  SizedBox(width: 8),
                  Text(
                    'Previous',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ElevatedButton(
             onPressed: () async {
                if (_userAnswers[_currentQuestionIndex] == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Please select an answer before proceeding!'),
                      backgroundColor: Colors.orange[800],
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                  return;
                }

                if (_currentQuestionIndex < _quizQuestions.length - 1) {
                  setState(() {
                    _currentQuestionIndex++;
                  });
                } else {
                  setState(() {
                    _quizCompleted = true;
                  });
                    await _saveQuizResult();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF006400),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                elevation: 3,
              ),
              child: Row(
                children: [
                  Text(
                    _currentQuestionIndex == _quizQuestions.length - 1
                        ? 'Finish'
                        : 'Next',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Question Status
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey,
                  blurRadius: 4,
                  offset: Offset(2, 2)
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Question Status',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(
                  _quizQuestions.length,
                      (index) => GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentQuestionIndex = index;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _userAnswers[index] == null
                            ? Colors.white.withValues(alpha: 0.3)
                            : _userAnswers[index]!
                            ? Colors.green
                            : Colors.red,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _currentQuestionIndex == index
                              ? Colors.white
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: _userAnswers[index] == null
                                ? Colors.white
                                : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildOptionButton(int index, Map<String, dynamic> question) {
    final isSelected = _userAnswers[_currentQuestionIndex] != null &&
        index == question['correctAnswer'];
    final isWrong = _userAnswers[_currentQuestionIndex] == false &&
        _userAnswers[_currentQuestionIndex] != null &&
        index != question['correctAnswer'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: ElevatedButton(
        onPressed: () => _answerQuestion(index),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected
              ? Colors.green.withValues(alpha: 0.9)
              : isWrong
              ? Colors.red.withValues(alpha: 0.8)
              : Colors.white,
          foregroundColor: isSelected || isWrong
              ? Colors.white
              : const Color(0xFF006400),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(
              color: isSelected
                  ? Colors.green
                  : isWrong
                  ? Colors.red
                  : const Color(0xFF006400),
              width: 2,
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          alignment: Alignment.centerLeft,
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected || isWrong
                    ? Colors.white
                    : const Color(0xFF006400),
                border: Border.all(
                  color: isSelected || isWrong
                      ? Colors.white
                      : const Color(0xFF006400),
                  width: 2,
                ),
              ),
              child: Center(
                child: isSelected
                    ? Icon(Icons.check,
                    size: 18,
                    color: Colors.green[800])
                    : isWrong
                    ? Icon(Icons.close,
                    size: 18,
                    color: Colors.red[800])
                    : Text(
                  String.fromCharCode(65 + index),
                  style: TextStyle(
                    color: isSelected || isWrong
                        ? const Color(0xFF006400)
                        : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                question['options'][index],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isSelected || isWrong
                      ? Colors.white
                      : const Color(0xFF006400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsScreen() {
    final percentage = (_score / _quizQuestions.length * 100).round();
    String resultMessage = '';
    Color resultColor = Colors.white;

    if (percentage >= 90) {
      resultMessage = 'Flutter Expert! Outstanding!';
      resultColor = Colors.white;
    } else if (percentage >= 70) {
      resultMessage = 'Great Job! You Know Flutter Well!';
      resultColor = Colors.white;
    } else if (percentage >= 50) {
      resultMessage = 'Good Effort! Keep Practicing Flutter!';
      resultColor = Colors.white;
    } else {
      resultMessage = 'Keep Learning! Flutter Gets Easier!';
      resultColor = Colors.white;
    }

    return Column(
      children: [
        // Result Card
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey,
                  blurRadius: 4,
                  offset: Offset(2, 2)
              ),
            ],
          ),
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Icon(
                Icons.flutter_dash,
                size: 80,
                color: Colors.white,
              ),
              const SizedBox(height: 20),
              Text(
                resultMessage,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: resultColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Score Circle
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: CircularProgressIndicator(
                      value: percentage / 100,
                      strokeWidth: 10,
                      backgroundColor: Colors.white.withValues(alpha: 0.3),
                      color: Colors.white,
                    ),
                  ),
                  Column(
                    children: [
                      const Text(
                        'Score',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$_score/${_quizQuestions.length}',
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '$percentage%',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Statistics
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatCard('Easy', Colors.green, _countQuestionsByDifficulty('Easy')),
                  _buildStatCard('Medium', Colors.orange, _countQuestionsByDifficulty('Medium')),
                  _buildStatCard('Hard', Colors.red, _countQuestionsByDifficulty('Hard')),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        // Action Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF006400),
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
              ),
              child: const Row(
                children: [
                  Icon(Icons.home),
                  SizedBox(width: 8),
                  Text(
                    'Back to Course',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            ElevatedButton(
              onPressed: _resetQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF006400),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
              ),
              child: const Row(
                children: [
                  Icon(Icons.refresh),
                  SizedBox(width: 8),
                  Text(
                    'Retry Quiz',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Review Answers Button
        ElevatedButton(
          onPressed: _showReviewAnswers,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF006400),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 3,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.reviews_sharp),
              SizedBox(width: 8),
              Text(
                'Review Answers',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStatCard(String difficulty, Color color, int count) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Center(
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          difficulty,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  int _countQuestionsByDifficulty(String difficulty) {
    return _quizQuestions.where((q) => q['difficulty'] == difficulty).length;
  }

  void _showReviewAnswers() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: Color(0xFF006400),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Quiz Review',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _quizQuestions.length,
                    itemBuilder: (context, index) {
                      final question = _quizQuestions[index];
                      final isCorrect = _userAnswers[index] == true;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF006400), Color(0xFF03C03C)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.grey,
                              blurRadius: 3,
                              offset: Offset(1, 1),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isCorrect ? Colors.green : Colors.red,
                                    ),
                                    child: Center(
                                      child: Icon(
                                        isCorrect ? Icons.check : Icons.close,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Q${index + 1}:',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: _getDifficultyColor(question['difficulty'])
                                          .withValues(alpha: 0.9),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text(
                                      question['difficulty'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                question['question'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                'Correct Answer: ${question['options'][question['correctAnswer']]}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.green[100],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'Explanation: ${question['explanation']}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}