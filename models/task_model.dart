// lib/models/task_model.dart
class Task {
  String id;
  String title;
  List<String> assignees;
  DateTime? startDate;
  DateTime? dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.assignees,
    this.startDate,
    this.dueDate,
    this.isCompleted = false,
  });
}

// BU EKSİK OLDUĞU İÇİN HATA ALIYORSUN:
class PlannerColumn {
  String title;
  List<Task> tasks;

  PlannerColumn({required this.title, required this.tasks});
}

class Planner {
  List<PlannerColumn> columns;

  Planner({required this.columns});
}
