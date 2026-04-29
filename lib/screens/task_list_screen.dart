import 'package:flutter/material.dart';
import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

import '../services/auth_service.dart';
import '../services/task_service.dart';
import 'add_edit_task_screen.dart';
import 'login_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final taskService = TaskService();
  final authService = AuthService();

  List<ParseObject> tasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    setState(() => isLoading = true);
    final loadedTasks = await taskService.getTasks();
    if (!mounted) return;
    setState(() {
      tasks = loadedTasks;
      isLoading = false;
    });
  }

  Future<void> deleteTask(String objectId) async {
    final response = await taskService.deleteTask(objectId);

    if (!mounted) return;

    if (response.success) {
      await loadTasks();
      _showMessage('Task deleted successfully');
    } else {
      _showMessage(response.error?.message ?? 'Delete failed');
    }
  }

  Future<void> logout() async {
    await authService.logoutUser();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  Future<void> toggleTask(ParseObject task) async {
    final objectId = task.objectId!;
    final title = task.get<String>('title') ?? '';
    final description = task.get<String>('description') ?? '';
    final isCompleted = task.get<bool>('isCompleted') ?? false;

    await taskService.updateTask(
      objectId: objectId,
      title: title,
      description: description,
      isCompleted: !isCompleted,
    );

    await loadTasks();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : tasks.isEmpty
              ? const Center(child: Text('No tasks found. Add your first task.'))
              : RefreshIndicator(
                  onRefresh: loadTasks,
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 90),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      final title = task.get<String>('title') ?? '';
                      final description = task.get<String>('description') ?? '';
                      final isCompleted = task.get<bool>('isCompleted') ?? false;

                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: Checkbox(
                            value: isCompleted,
                            onChanged: (_) => toggleTask(task),
                          ),
                          title: Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              decoration: isCompleted ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          subtitle: Text(description),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Edit',
                                icon: const Icon(Icons.edit),
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => AddEditTaskScreen(task: task),
                                    ),
                                  );
                                  await loadTasks();
                                },
                              ),
                              IconButton(
                                tooltip: 'Delete',
                                icon: const Icon(Icons.delete),
                                onPressed: () => deleteTask(task.objectId!),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
          );
          await loadTasks();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }
}
