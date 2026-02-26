import '../models/task.dart';

abstract class TaskRepository {
  List<Task> getAll();
  Task? getById(String id);
  void add(Task task);
  void update(Task task);
  void delete(String id);
  void toggleComplete(String id);
}