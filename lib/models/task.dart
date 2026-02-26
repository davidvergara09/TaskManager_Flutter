enum Priority { high, medium, low }
enum Category { work, personal, study, other }

class Task {
  final String id;
  String title;
  String description;
  Priority priority;
  Category category;
  bool completed;
  final DateTime createdAt;
  DateTime? dueDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.category,
    this.completed = false,
    required this.createdAt,
    this.dueDate,
  });

  String get priorityLabel => switch (priority) {
        Priority.high   => 'High',
        Priority.medium => 'Medium',
        Priority.low    => 'Low',
      };

  String get categoryLabel => switch (category) {
        Category.work     => 'Work',
        Category.personal => 'Personal',
        Category.study    => 'Study',
        Category.other    => 'Other',
      };

  Task copyWith({
    String? title,
    String? description,
    Priority? priority,
    Category? category,
    bool? completed,
    DateTime? dueDate,
  }) =>
      Task(
        id: id,
        title: title ?? this.title,
        description: description ?? this.description,
        priority: priority ?? this.priority,
        category: category ?? this.category,
        completed: completed ?? this.completed,
        createdAt: createdAt,
        dueDate: dueDate ?? this.dueDate,
      );
}