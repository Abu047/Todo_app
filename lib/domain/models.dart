/// One to-do item. It is immutable: use copyWith to make a changed copy.
class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.note = '',
    this.dueDate,
    this.isDone = false,
  });

  final String id;
  final String title;
  final String note;
  final DateTime? dueDate;
  final bool isDone;

  Todo copyWith({bool? isDone}) => Todo(
        id: id,
        title: title,
        note: note,
        dueDate: dueDate,
        isDone: isDone ?? this.isDone,
      );

  // Used to save the to-do as text, and to read it back.
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'note': note,
        'dueDate': dueDate?.toIso8601String(),
        'isDone': isDone,
      };

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
        id: json['id'] as String,
        title: json['title'] as String,
        // 'description' is the old name, so older saved data still loads.
        note: (json['note'] ?? json['description'] ?? '') as String,
        dueDate: json['dueDate'] == null
            ? null
            : DateTime.parse(json['dueDate'] as String),
        isDone: json['isDone'] as bool? ?? false,
      );
}
