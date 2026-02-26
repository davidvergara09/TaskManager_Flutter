import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../repositories/task_repository_impl.dart';

enum SortBy { date, priority, title }

class TaskProvider extends ChangeNotifier {
  final TaskRepository _repository = InMemoryTaskRepository();
  String _search = '';
  Priority? _filterPriority;
  Category? _filterCategory;
  SortBy _sortBy = SortBy.date;

  String get search => _search;
  SortBy get sortBy => _sortBy;
  Priority? get filterPriority => _filterPriority;
  Category? get filterCategory => _filterCategory;

  List<Task> get tasks {
    var list = _repository.getAll().toList();

    if (_search.isNotEmpty) {
      list = list
          .where((t) =>
              t.title.toLowerCase().contains(_search.toLowerCase()) ||
              t.description.toLowerCase().contains(_search.toLowerCase()))
          .toList();
    }
    if (_filterPriority != null) {
      list = list.where((t) => t.priority == _filterPriority).toList();
    }
    if (_filterCategory != null) {
      list = list.where((t) => t.category == _filterCategory).toList();
    }

    switch (_sortBy) {
      case SortBy.date:
        list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case SortBy.priority:
        list.sort((a, b) => a.priority.index.compareTo(b.priority.index));
      case SortBy.title:
        list.sort((a, b) => a.title.compareTo(b.title));
    }
    return list;
  }

  int get total => _repository.getAll().length;
  int get completedCount => _repository.getAll().where((t) => t.completed).length;
  int get pendingCount => total - completedCount;

  void setSearch(String v) { _search = v; notifyListeners(); }
  void setSortBy(SortBy v) { _sortBy = v; notifyListeners(); }
  void setFilterPriority(Priority? v) { _filterPriority = v; notifyListeners(); }
  void setFilterCategory(Category? v) { _filterCategory = v; notifyListeners(); }

  void add({
    required String title,
    required String description,
    required Priority priority,
    required Category category,
    DateTime? dueDate,
  }) {
    _repository.add(Task(
      id: const Uuid().v4(),
      title: title,
      description: description,
      priority: priority,
      category: category,
      createdAt: DateTime.now(),
      dueDate: dueDate,
    ));
    notifyListeners();
  }

  void update(Task task) {
    _repository.update(task);
    notifyListeners();
  }

  void delete(String id) {
    _repository.delete(id);
    notifyListeners();
  }

  void toggleComplete(String id) {
    _repository.toggleComplete(id);
    notifyListeners();
  }

  Task? getById(String id) => _repository.getById(id);
}