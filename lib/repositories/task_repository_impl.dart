import '../models/task.dart';
import 'task_repository.dart';

class InMemoryTaskRepository implements TaskRepository {
  final List<Task> _store = [];

  @override
  List<Task> getAll() => List.unmodifiable(_store);

  @override
  Task? getById(String id) {
    try {
      return _store.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  void add(Task task) => _store.insert(0, task);

  @override
  void update(Task task) {
    final idx = _store.indexWhere((t) => t.id == task.id);
    if (idx != -1) _store[idx] = task;
  }

  @override
  void delete(String id) => _store.removeWhere((t) => t.id == id);

  @override
  void toggleComplete(String id) {
    final t = getById(id);
    if (t != null) update(t.copyWith(completed: !t.completed));
  }
}