class Task {
  final String id;
  final String title;
  final DateTime createdAt;
  bool done;

  Task({
    required this.id,
    required this.title,
    required this.createdAt,
    this.done = false,
  });

  Task copyWith({String? title, bool? done}) => Task(
        id: id,
        title: title ?? this.title,
        createdAt: createdAt,
        done: done ?? this.done,
      );
}
