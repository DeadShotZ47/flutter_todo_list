class Todo {
  final String id;
  final String title;
  final bool isDone;
  final String description;

  Todo({
    required this.id,
    required this.title,
    this.isDone = false,
    required this.description,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone,
      'description': description,
    };
  }

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      isDone: json['isDone'],
      description: json['description'] ?? '',
    );
  }

  Todo copyWith({
    String? id,
    String? title,
    bool? isDone,
    String? description,
  }) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      description: description ?? this.description,
    );
  }
}
