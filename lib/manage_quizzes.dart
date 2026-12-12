import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'manage_quiz_questions.dart';

class ManageQuizzes extends StatelessWidget {
  const ManageQuizzes({super.key});

  static const Color primaryColor = Color(0xFF006400);

  // Open Quiz Questions Screen
  void openQuizQuestions(
    BuildContext context,
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ManageQuizQuestions(
          quizId: doc.id,
          quizTitle: (data['title'] ?? 'Untitled Quiz').toString(),
        ),
      ),
    );
  }

  // Show Add / Edit Quiz Dialog
  Future<Map<String, dynamic>?> showQuizForm(
    BuildContext context, {
    String title = '',
    String description = '',
    int totalQuestions = 0,
    bool isEdit = false,
  }) {
    return showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return QuizFormDialog(
          title: title,
          description: description,
          totalQuestions: totalQuestions,
          isEdit: isEdit,
        );
      },
    );
  }

  // Add Quiz
  Future<void> addQuiz(BuildContext context) async {
    final result = await showQuizForm(context);

    if (result == null || !context.mounted) return;

    try {
      await FirebaseFirestore.instance.collection('quizzes').add({
        'title': result['title'],
        'description': result['description'],
        'totalQuestions': result['totalQuestions'],
        'isActive': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quiz added successfully!')),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding quiz: $e')),
      );
    }
  }

  // Edit Quiz
  Future<void> editQuiz(
    BuildContext context,
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) async {
    final data = doc.data() ?? {};

    final result = await showQuizForm(
      context,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      totalQuestions: (data['totalQuestions'] as num?)?.toInt() ?? 0,
      isEdit: true,
    );

    if (result == null || !context.mounted) return;

    try {
      await doc.reference.update({
        'title': result['title'],
        'description': result['description'],
        'totalQuestions': result['totalQuestions'],
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quiz updated successfully!')),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating quiz: $e')),
      );
    }
  }

  // Activate / Deactivate Quiz
  Future<void> toggleQuiz(
    BuildContext context,
    DocumentSnapshot<Map<String, dynamic>> doc,
    bool value,
  ) async {
    try {
      await doc.reference.update({
        'isActive': value,
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            value
                ? 'Quiz activated successfully!'
                : 'Quiz deactivated successfully!',
          ),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // Delete Quiz
  Future<void> deleteQuiz(
    BuildContext context,
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Quiz'),
          content: const Text(
            'Are you sure you want to delete this quiz?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm != true || !context.mounted) return;

    try {
      await doc.reference.delete();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quiz deleted successfully!')),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F2),

      appBar: AppBar(
        title: const Text(
          'Manage Quizzes',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('quizzes')
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final quizzes = snapshot.data?.docs ?? [];

          if (quizzes.isEmpty) {
            return const Center(
              child: Text(
                'No quizzes found. Add your first quiz!',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: quizzes.length,

            itemBuilder: (context, index) {
              final doc = quizzes[index];
              final data = doc.data();

              final title = data['title'] ?? 'Untitled Quiz';
              final description =
                  data['description'] ?? 'No description';
              final totalQuestions = data['totalQuestions'] ?? 0;
              final isActive = data['isActive'] == true;

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(12),

                  child: Column(
                    children: [
                      ListTile(
                        onTap: () {
                          openQuizQuestions(context, doc);
                        },

                        leading: CircleAvatar(
                          backgroundColor: const Color(0xFFE0F2E1),
                          child: Icon(
                            Icons.quiz,
                            color: primaryColor,
                          ),
                        ),

                        title: Text(
                          title.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(description.toString()),
                            const SizedBox(height: 5),
                            Text(
                              'Total Questions: $totalQuestions',
                              style: const TextStyle(
                                color: primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 5),
                            TextButton(
                              onPressed: () {
                                openQuizQuestions(context, doc);
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                alignment: Alignment.centerLeft,
                              ),
                              child: const Text(
                                'Tap here to manage questions',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                        ),

                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                        ),
                      ),

                      const Divider(),

                      Row(
                        children: [
                          const Text(
                            'Active',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          Switch(
                            value: isActive,
                            activeThumbColor: primaryColor,
                            onChanged: (value) {
                              toggleQuiz(context, doc, value);
                            },
                          ),

                          const Spacer(),

                          IconButton(
                            onPressed: () {
                              editQuiz(context, doc);
                            },
                            icon: const Icon(
                              Icons.edit,
                              color: primaryColor,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              deleteQuiz(context, doc);
                            },
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          addQuiz(context);
        },
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Quiz'),
      ),
    );
  }
}

// Separate Stateful Dialog for Add / Edit Quiz
class QuizFormDialog extends StatefulWidget {
  final String title;
  final String description;
  final int totalQuestions;
  final bool isEdit;

  const QuizFormDialog({
    super.key,
    required this.title,
    required this.description,
    required this.totalQuestions,
    required this.isEdit,
  });

  @override
  State<QuizFormDialog> createState() => _QuizFormDialogState();
}

class _QuizFormDialogState extends State<QuizFormDialog> {
  static const Color primaryColor = Color(0xFF006400);

  final formKey = GlobalKey<FormState>();

  late final TextEditingController titleController;
  late final TextEditingController descriptionController;
  late final TextEditingController questionsController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.title);
    descriptionController =
        TextEditingController(text: widget.description);
    questionsController = TextEditingController(
      text: widget.totalQuestions.toString(),
    );
  }

  void saveQuiz() {
    if (!formKey.currentState!.validate()) return;

    final questions = int.tryParse(questionsController.text.trim());

    if (questions == null) return;

    Navigator.of(context).pop({
      'title': titleController.text.trim(),
      'description': descriptionController.text.trim(),
      'totalQuestions': questions,
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    questionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.isEdit ? 'Edit Quiz' : 'Add New Quiz',
      ),

      content: Form(
        key: formKey,

        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Quiz Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter quiz title';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: questionsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Total Questions',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final number = int.tryParse(value ?? '');

                  if (number == null || number < 0) {
                    return 'Enter a valid number';
                  }

                  return null;
                },
              ),
            ],
          ),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: saveQuiz,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
          ),
          child: Text(
            widget.isEdit ? 'Update' : 'Add Quiz',
          ),
        ),
      ],
    );
  }
}