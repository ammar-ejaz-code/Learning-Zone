import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PythonFinalQuiz extends StatefulWidget {
  const PythonFinalQuiz({super.key});

  @override
  State<PythonFinalQuiz> createState() => _PythonFinalQuizState();
}

class _PythonFinalQuizState extends State<PythonFinalQuiz> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  late List<bool?> _userAnswers;
  bool _quizCompleted = false;
  int _selectedWrongOption = -1;

  final List<Map<String, dynamic>> _quizQuestions = [
    {
      'question': 'What is Python primarily used for?',
      'options': [
        'Web development only',
        'Data science only',
        'Multiple types of programming',
        'Hardware designing only'
      ],
      'correctAnswer': 2,
      'difficulty': 'Easy',
      'explanation': 'Python is a versatile language used for web development, AI, data science, automation, and more.'
    },
    {
      'question': 'Who developed Python?',
      'options': [
        'James Gosling',
        'Guido van Rossum',
        'Dennis Ritchie',
        'Bjarne Stroustrup'
      ],
      'correctAnswer': 1,
      'difficulty': 'Easy',
      'explanation': 'Python was created by Guido van Rossum and first released in 1991.'
    },
    {
      'question': 'Which keyword is used to define a function?',
      'options': [
        'function',
        'define',
        'def',
        'fun'
      ],
      'correctAnswer': 2,
      'difficulty': 'Easy',
      'explanation': 'The def keyword is used to define functions in Python.'
    },
    {
      'question': 'What is the output of len([10, 20, 30])?',
      'options': [
        '2',
        '3',
        '4',
        '30'
      ],
      'correctAnswer': 1,
      'difficulty': 'Easy',
      'explanation': 'The len() function returns the number of elements in a list. Here there are 3 elements.'
    },
    {
      'question': 'What is the difference between a list and a tuple?',
      'options': [
        'Both are immutable',
        'List is mutable and tuple is immutable',
        'Tuple is mutable',
        'Both are only used for numbers'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'Lists can be modified after creation, whereas tuples cannot be modified.'
    },
    {
      'question': 'What is a Python dictionary?',
      'options': [
        'A collection of key-value pairs',
        'A collection of only numbers',
        'A function',
        'A loop'
      ],
      'correctAnswer': 0,
      'difficulty': 'Medium',
      'explanation': 'A dictionary stores data in key-value pairs and is written using curly brackets.'
    },
    {
      'question': 'What does the try-except block do?',
      'options': [
        'Creates a function',
        'Handles exceptions',
        'Creates a loop',
        'Declares variables'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'try-except is used to handle runtime errors and prevent unexpected program termination.'
    },
    {
      'question': 'What is a lambda function?',
      'options': [
        'A class',
        'An anonymous function',
        'A loop',
        'A module'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'A lambda function is a small anonymous function defined using the lambda keyword.'
    },
    {
      'question': 'What is inheritance in Python?',
      'options': [
        'Deleting a class',
        'A child class acquiring features of a parent class',
        'Creating a loop',
        'Importing a module'
      ],
      'correctAnswer': 1,
      'difficulty': 'Medium',
      'explanation': 'Inheritance allows a class to reuse attributes and methods from another class.'
    },
    {
      'question': 'What is a Python decorator?',
      'options': [
        'A loop structure',
        'A function that modifies another function behavior',
        'A data type',
        'A database'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': 'Decorators modify or extend function behavior without changing the original function code.'
    },
    {
      'question': 'What is a generator in Python?',
      'options': [
        'A function using yield to produce values',
        'A normal variable',
        'A class constructor',
        'A database connection'
      ],
      'correctAnswer': 0,
      'difficulty': 'Hard',
      'explanation': 'Generators produce values one at a time using yield, helping save memory.'
    },
    {
      'question': 'What is the purpose of __init__()?',
      'options': [
        'To delete an object',
        'To initialize a newly created object',
        'To import a module',
        'To stop a program'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': '__init__() is an initializer method that sets up an object after it is created.'
    },
    {
      'question': 'What is the difference between shallow copy and deep copy?',
      'options': [
        'They are always identical',
        'Deep copy recursively copies nested objects',
        'Shallow copy deletes objects',
        'Deep copy only copies numbers'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': 'A shallow copy shares references to nested objects, while a deep copy recursively duplicates them.'
    },
    {
      'question': 'What is a context manager in Python?',
      'options': [
        'A tool for managing resources',
        'A type of loop',
        'A mathematical operator',
        'A variable declaration'
      ],
      'correctAnswer': 0,
      'difficulty': 'Hard',
      'explanation': 'Context managers manage resources using the with statement and handle cleanup automatically.'
    },
    {
      'question': 'What is the Global Interpreter Lock (GIL)?',
      'options': [
        'A Python library',
        'A mechanism in standard GIL-enabled CPython that allows one thread at a time to execute Python bytecode',
        'A database tool',
        'A type of function'
      ],
      'correctAnswer': 1,
      'difficulty': 'Hard',
      'explanation': 'The GIL in standard CPython builds with the GIL enabled limits simultaneous Python bytecode execution by threads in one process.'
    },
  ];

Future<void> _saveQuizResult() async {
  try {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      debugPrint('Student is not logged in');
      return;
    }

    await FirebaseFirestore.instance
        .collection('student_results')
        .add({
      'quizId': 'python_final',
      'quizTitle': 'Python',
      'score': _score,
      'studentId': user.uid,
      'studentName': user.displayName ?? user.email ?? 'Student',
      'timestamp': FieldValue.serverTimestamp(),
      'total': _quizQuestions.length,
    });

    debugPrint('Python quiz result saved successfully!');
  } catch (e) {
    debugPrint('Error saving quiz result: $e');
  }
}

  @override
  void initState() {
    super.initState();
    _userAnswers = List.filled(_quizQuestions.length, null);
  }
  void _answerQuestion(int selectedOption) {
  if (_userAnswers[_currentQuestionIndex] != null) return;

  setState(() {
    _selectedWrongOption = selectedOption;

    _userAnswers[_currentQuestionIndex] =
        selectedOption ==
        _quizQuestions[_currentQuestionIndex]['correctAnswer'];

    if (_userAnswers[_currentQuestionIndex] == true) {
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
      _selectedWrongOption = -1;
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
              onPressed: () => Navigator.pop(context),
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'PYTHON FINAL QUIZ',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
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
        Container(
          decoration: _cardDecoration(),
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(
                        currentQuestion['difficulty'],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      currentQuestion['difficulty'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          decoration: _cardDecoration(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Text(
                      '${_currentQuestionIndex + 1}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF006400),
                      ),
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
              ...List.generate(
                currentQuestion['options'].length,
                (index) => _buildOptionButton(index, currentQuestion),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: _currentQuestionIndex > 0 ? _previousQuestion : null,
              child: const Text('Previous'),
            ),
            ElevatedButton(
onPressed: () {
  if (_userAnswers[_currentQuestionIndex] == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please select an answer first!'),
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

    _saveQuizResult();
  }
},

              child: Text(
                _currentQuestionIndex == _quizQuestions.length - 1
                    ? 'Finish'
                    : 'Next',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          decoration: _cardDecoration(),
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
                      setState(() => _currentQuestionIndex = index);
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
                          style: const TextStyle(
                            color: Colors.white,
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
    final answered = _userAnswers[_currentQuestionIndex] != null;
    final correct = index == question['correctAnswer'];
    final selectedWrong = answered &&
        !correct &&
        _userAnswers[_currentQuestionIndex] == false &&
        index == _getSelectedWrongOption();

    final isSelectedCorrect = answered && correct;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: answered ? null : () => _answerQuestion(index),
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelectedCorrect
              ? Colors.green
              : selectedWrong
                  ? Colors.red
                  : Colors.white,
          disabledBackgroundColor: isSelectedCorrect
              ? Colors.green
              : selectedWrong
                  ? Colors.red
                  : Colors.white,
          foregroundColor: isSelectedCorrect || selectedWrong
              ? Colors.white
              : const Color(0xFF006400),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          alignment: Alignment.centerLeft,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(
              color: isSelectedCorrect
                  ? Colors.green
                  : selectedWrong
                      ? Colors.red
                      : const Color(0xFF006400),
              width: 2,
            ),
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: isSelectedCorrect || selectedWrong
                  ? Colors.white
                  : const Color(0xFF006400),
              child: Text(
                String.fromCharCode(65 + index),
                style: TextStyle(
                  color: isSelectedCorrect
                      ? Colors.green
                      : selectedWrong
                          ? Colors.red
                          : Colors.white,
                  fontWeight: FontWeight.bold,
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
                  color: isSelectedCorrect || selectedWrong
                      ? Colors.white
                      : const Color(0xFF006400),
                ),
              ),
            ),
            if (answered && correct)
              const Icon(Icons.check_circle, color: Colors.white),
            if (selectedWrong)
              const Icon(Icons.cancel, color: Colors.white),
          ],
        ),
      ),
    );
  }

  int _getSelectedWrongOption() {
    // Selected option is stored separately below.
    return _selectedWrongOption;
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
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
          offset: Offset(2, 2),
        ),
      ],
    );
  }

  Widget _buildResultsScreen() {
    final percentage = (_score / _quizQuestions.length * 100).round();

    String resultMessage;
    if (percentage >= 90) {
      resultMessage = 'Excellent! Python Master!';
    } else if (percentage >= 70) {
      resultMessage = 'Great Job! Well done!';
    } else if (percentage >= 50) {
      resultMessage = 'Good Effort! Keep learning!';
    } else {
      resultMessage = 'Keep practicing! You can do better!';
    }

    return Column(
      children: [
        Container(
          decoration: _cardDecoration(),
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Icon(
                percentage >= 70 ? Icons.emoji_events : Icons.school,
                size: 80,
                color: Colors.white,
              ),
              const SizedBox(height: 20),
              Text(
                resultMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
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
                      const Text('Score',
                          style: TextStyle(color: Colors.white)),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatCard('Easy', Colors.green,
                      _countQuestionsByDifficulty('Easy')),
                  _buildStatCard('Medium', Colors.orange,
                      _countQuestionsByDifficulty('Medium')),
                  _buildStatCard('Hard', Colors.red,
                      _countQuestionsByDifficulty('Hard')),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.home),
              label: const Text('Back to Course'),
            ),
            ElevatedButton.icon(
              onPressed: _resetQuiz,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry Quiz'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: _showReviewAnswers,
          icon: const Icon(Icons.reviews_sharp),
          label: const Text('Review Answers'),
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
    return _quizQuestions
        .where((q) => q['difficulty'] == difficulty)
        .length;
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
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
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
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _quizQuestions.length,
                    itemBuilder: (context, index) {
                      final question = _quizQuestions[index];
                      final isCorrect = _userAnswers[index] == true;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        decoration: _cardDecoration(),
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  isCorrect ? Icons.check_circle : Icons.cancel,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Q${index + 1}: ${question['difficulty']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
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
                            const SizedBox(height: 12),
                            Text(
                              'Correct Answer: ${question['options'][question['correctAnswer']]}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Explanation: ${question['explanation']}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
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
