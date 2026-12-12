import 'dart:math';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:learning_zone/quiz/quiz_result.dart';
import 'package:learning_zone/model_class/question_class.dart';
import 'package:learning_zone/navigation.dart';

class QuizPage extends StatefulWidget {
  final String quizId;
  final String quizTitle;

  const QuizPage({
    super.key,
    required this.quizId,
    required this.quizTitle,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  static const Color primaryColor = Color(0xFF008000);

  int currentIndex = 0;
  List<Question> questions = [];
  List<int> selectedAnswers = [];

  bool isLoading = true;
  bool isSubmitting = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  Future<void> loadQuestions() async {
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('quizzes')
          .doc(widget.quizId)
          .collection('questions')
          .get();

      final loadedQuestions = <Question>[];

      for (final doc in snapshot.docs) {
        final data = doc.data();

        final questionText = data['question']?.toString().trim() ?? '';
        final rawOptions = data['options'];
        final correctAnswer = data['correctAnswer']?.toString() ?? '';

        if (questionText.isEmpty || rawOptions is! List) {
          continue;
        }

        final options = rawOptions.map((item) => item.toString()).toList();

        // Is quiz mein har question ke 4 options required hain.
        if (options.length != 4) {
          continue;
        }

        final correctIndex = options.indexOf(correctAnswer);
        if (correctIndex == -1) {
          continue;
        }

        loadedQuestions.add(
          Question(
            text: questionText,
            options: options,
            correctIndex: correctIndex,
          ),
        );
      }

      if (!mounted) return;

      loadedQuestions.shuffle(Random());

      setState(() {
        questions = loadedQuestions;
        selectedAnswers = List<int>.filled(loadedQuestions.length, -1);
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

Future<void> goToResultPage() async {
  if (isSubmitting) return;

  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Please login first!')),
    );
    return;
  }

  if (questions.isEmpty) return;

  setState(() {
    isSubmitting = true;
  });

  int score = 0;

  for (int i = 0; i < questions.length; i++) {
    if (selectedAnswers[i] == questions[i].correctIndex) {
      score++;
    }
  }

  try {
    await FirebaseFirestore.instance
        .collection('student_results')
        .add({
      'studentId': user.uid,
      'studentName':
          user.displayName ?? user.email ?? 'Unknown Student',
      'quizId': widget.quizId,
      'quizTitle': widget.quizTitle,
      'score': score,
      'total': questions.length,
      'timestamp': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultPage(
          score: score,
          total: questions.length,
        ),
      ),
    );
  } catch (e) {
    if (!mounted) return;

    setState(() {
      isSubmitting = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Unable to save result: $e')),
    );
  }
}
  Future<void> confirmFinish() async {
    final unanswered =
        selectedAnswers.where((answer) => answer == -1).length;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Finish Quiz'),
          content: Text(
            unanswered > 0
                ? 'You have $unanswered unanswered questions. Do you want to finish?'
                : 'Are you sure you want to submit your quiz?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Continue Quiz'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      goToResultPage();
    }
  }

  void goBackToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Navigation()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: primaryColor,
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: goBackToHome,
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                widget.quizTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),
          ],
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline,
                            color: Colors.red, size: 42),
                        const SizedBox(height: 12),
                        const Text(
                          'Questions load nahi ho sake.',
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isLoading = true;
                              errorMessage = null;
                            });
                            loadQuestions();
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  ),
                )
              : questions.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'Is quiz mein abhi koi valid question available nahi hai.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Question ${currentIndex + 1} of ${questions.length}',
                            style: const TextStyle(
                              color: primaryColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                            value: (currentIndex + 1) / questions.length,
                            backgroundColor: Colors.green.shade100,
                            color: primaryColor,
                            minHeight: 7,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          const SizedBox(height: 25),
                          Text(
                            questions[currentIndex].text,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Expanded(
                            child: RadioGroup<int>(
                              groupValue: selectedAnswers[currentIndex],
                              onChanged: (value) {
                                if (value == null) return;
                                setState(() {
                                  selectedAnswers[currentIndex] = value;
                                });
                              },
                              child: ListView.builder(
                                itemCount:
                                    questions[currentIndex].options.length,
                                itemBuilder: (context, index) {
                                  final option =
                                      questions[currentIndex].options[index];
                                  final isSelected =
                                      selectedAnswers[currentIndex] == index;

                                  return Card(
                                    elevation: 2,
                                    margin: const EdgeInsets.only(bottom: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      side: BorderSide(
                                        color: isSelected
                                            ? primaryColor
                                            : Colors.transparent,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: RadioListTile<int>(
                                      value: index,
                                      activeColor: primaryColor,
                                      title: Text(
                                        option,
                                        style:
                                            const TextStyle(fontSize: 16),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              if (currentIndex > 0) ...[
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        currentIndex--;
                                      });
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.grey.shade700,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.all(15),
                                    ),
                                    child: const Text('Previous'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                              ],
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (currentIndex < questions.length - 1) {
                                      setState(() {
                                        currentIndex++;
                                      });
                                    } else {
                                      confirmFinish();
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryColor,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.all(15),
                                  ),
                                  child: Text(
                                    currentIndex == questions.length - 1
                                        ? 'Finish'
                                        : 'Next',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
    );
  }
}
