class Task {
  final String id;
  final String title;
  final String courseName;
  final String description;
  final String dueDate;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    required this.courseName,
    required this.description,
    required this.dueDate,
    this.isCompleted = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      courseName: json['courseName'] as String? ?? '',
      description: json['description'] as String? ?? '',
      dueDate: json['dueDate'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Task copyWith({
    String? id,
    String? title,
    String? courseName,
    String? description,
    String? dueDate,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
