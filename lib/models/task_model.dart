class TaskModel {
  String? id; 
  String title;
  String description;
  DateTime date;
  int priority; 
  bool isDone;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.priority,
    this.isDone = false,
    
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'priority': priority,
      'isDone': isDone,
    };
  }

  
  factory TaskModel.fromjason(Map<String, dynamic> map, String docId) {
    return TaskModel(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: DateTime.parse(map['date']),
      priority: map['priority'] ?? 0,
      isDone: map['isDone'] ?? false,
    );
  }
}
      