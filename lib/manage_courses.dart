
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageCourses extends StatelessWidget {
  const ManageCourses({super.key});

  final Color primaryColor = const Color(0xFF006400);

  // Add and Edit Course Dialog
  Future<bool?> courseDialog(
    BuildContext context,
    TextEditingController titleController,
    TextEditingController descriptionController,
    TextEditingController imageController,
    String dialogTitle,
  ) {
    final formKey = GlobalKey<FormState>();

    return showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(dialogTitle),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Course Title',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Enter course title';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: descriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                    ),
                    maxLines: 3,
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: imageController,
                    decoration: const InputDecoration(
                      labelText: 'Image Asset Path',
                      hintText: 'assets/flutterc.jpeg',
                    ),
                  ),
                ],
              ),
            ),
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
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // Add New Course
  Future<void> addCourse(BuildContext context) async {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final imageController = TextEditingController();

    try {
      final result = await courseDialog(
        context,
        titleController,
        descriptionController,
        imageController,
        'Add New Course',
      );

      if (result != true) return;

      final docRef = FirebaseFirestore.instance
          .collection('courses')
          .doc();

      await docRef.set({
        'courseId': docRef.id,
        'title': titleController.text.trim(),
        'description': descriptionController.text.trim(),
        'image': imageController.text.trim(),
        'isActive': true,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Course added successfully!'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      titleController.dispose();
      descriptionController.dispose();
      imageController.dispose();
    }
  }

  // Edit Course
  Future<void> editCourse(
    BuildContext context,
    DocumentSnapshot doc,
  ) async {
    final data = doc.data() as Map<String, dynamic>;

    final titleController = TextEditingController(
      text: data['title'] ?? '',
    );

    final descriptionController = TextEditingController(
      text: data['description'] ?? '',
    );

    final imageController = TextEditingController(
      text: data['image'] ?? '',
    );

    try {
      final result = await courseDialog(
        context,
        titleController,
        descriptionController,
        imageController,
        'Edit Course',
      );

      if (result != true) return;

      await doc.reference.update({
        'title': titleController.text.trim(),
        'description': descriptionController.text.trim(),
        'image': imageController.text.trim(),
      });

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Course updated successfully!'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      titleController.dispose();
      descriptionController.dispose();
      imageController.dispose();
    }
  }

  // Delete Course
  Future<void> deleteCourse(
    BuildContext context,
    DocumentSnapshot doc,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Course'),
          content: const Text(
            'Are you sure you want to delete this course?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      await doc.reference.delete();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Course deleted successfully!'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // Activate / Deactivate Course
  Future<void> toggleCourse(
    BuildContext context,
    DocumentSnapshot doc,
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
                ? 'Course activated successfully!'
                : 'Course deactivated successfully!',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F2),

      appBar: AppBar(
        title: const Text(
          'Manage Courses',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF006400),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      // Add Course Button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        onPressed: () {
          addCourse(context);
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Course'),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('courses')
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final courses = snapshot.data!.docs;

          if (courses.isEmpty) {
            return const Center(
              child: Text('No courses found'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: courses.length,

            itemBuilder: (context, index) {
              final doc = courses[index];

              final data =
                  doc.data() as Map<String, dynamic>;

              final title =
                  data['title'] ?? 'Untitled Course';

              final description =
                  data['description'] ?? 'No description';

              final isActive =
                  data['isActive'] == true;

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(
                  bottom: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(12),

                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              const Color(0xFFE0F2E1),
                          child: Icon(
                            Icons.menu_book,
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

                        subtitle: Text(
                          description.toString(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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
                              toggleCourse(
                                context,
                                doc,
                                value,
                              );
                            },
                          ),

                          const Spacer(),

                          TextButton.icon(
                            onPressed: () {
                              editCourse(context, doc);
                            },
                            icon: const Icon(Icons.edit),
                            label: const Text('Edit'),
                            style: TextButton.styleFrom(
                              foregroundColor: primaryColor,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              deleteCourse(context, doc);
                            },
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            tooltip: 'Delete Course',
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
    );
  }
}
