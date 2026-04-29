import 'package:flutter/material.dart';
import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

import '../services/task_service.dart';

class AddEditTaskScreen extends StatefulWidget {
  final ParseObject? task;

  const AddEditTaskScreen({super.key, this.task});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final taskService = TaskService();

  bool isCompleted = false;
  bool isLoading = false;

  bool get isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      titleController.text = widget.task!.get<String>('title') ?? '';
      descriptionController.text = widget.task!.get<String>('description') ?? '';
      isCompleted = widget.task!.get<bool>('isCompleted') ?? false;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> saveTask() async {
    final title = titleController.text.trim();
    final description = descriptionController.text.trim();

    if (title.isEmpty) {
      _showMessage('Task title is required');
      return;
    }

    setState(() => isLoading = true);

    ParseResponse response;

    if (isEditing) {
      response = await taskService.updateTask(
        objectId: widget.task!.objectId!,
        title: title,
        description: description,
        isCompleted: isCompleted,
      );
    } else {
      response = await taskService.createTask(title: title, description: description);
    }

    if (!mounted) return;
    setState(() => isLoading = false);

    if (response.success) {
      Navigator.pop(context);
    } else {
      _showMessage(response.error?.message ?? 'Operation failed');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Task' : 'Add Task')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Task Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (isEditing)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: isCompleted,
                onChanged: (value) => setState(() => isCompleted = value ?? false),
                title: const Text('Mark as completed'),
              ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: isLoading ? null : saveTask,
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(isEditing ? 'Update Task' : 'Create Task'),
            ),
          ],
        ),
      ),
    );
  }
}
