import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';

class TaskService {
  Future<ParseResponse> createTask({
    required String title,
    required String description,
  }) async {
    final currentUser = await ParseUser.currentUser() as ParseUser?;

    final task = ParseObject('Task')
      ..set<String>('title', title)
      ..set<String>('description', description)
      ..set<bool>('isCompleted', false)
      ..set<ParseUser?>('user', currentUser);

    return task.save();
  }

  Future<List<ParseObject>> getTasks() async {
    final currentUser = await ParseUser.currentUser() as ParseUser?;

    final query = QueryBuilder<ParseObject>(ParseObject('Task'))
      ..whereEqualTo('user', currentUser)
      ..orderByDescending('createdAt');

    final response = await query.query();

    if (response.success && response.results != null) {
      return response.results!.cast<ParseObject>();
    }

    return [];
  }

  Future<ParseResponse> updateTask({
    required String objectId,
    required String title,
    required String description,
    required bool isCompleted,
  }) async {
    final task = ParseObject('Task')..objectId = objectId;

    task
      ..set<String>('title', title)
      ..set<String>('description', description)
      ..set<bool>('isCompleted', isCompleted);

    return task.save();
  }

  Future<ParseResponse> deleteTask(String objectId) async {
    final task = ParseObject('Task')..objectId = objectId;
    return task.delete();
  }
}
