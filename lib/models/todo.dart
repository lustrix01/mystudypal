class Todo {
  String title;
  String category;
  String priority;
  String date;
  bool done;

  Todo({
    required this.title,
    required this.category,
    required this.priority,
    required this.date,
    this.done = false,
  });

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "category": category,
      "priority": priority,
      "date": date,
      "done": done,
    };
  }

  factory Todo.fromMap(Map map) {
    return Todo(
      title: map['title'],
      category: map['category'],
      priority: map['priority'],
      date: map['date'],
      done: map['done'],
    );
  }
}
