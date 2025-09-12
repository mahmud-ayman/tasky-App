import 'dart:convert';

class TaskModel {
  String? id; // ده بيمثل الـ documentId من Firestore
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

  // تحويل TaskModel ➡️ Map (JSON object)
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'date': date.toIso8601String(), // نخزن التاريخ كـ String ISO
      'priority': priority,
      'isDone': isDone,
    };
  }

  // تحويل Map ➡️ TaskModel
  factory TaskModel.fromJson(Map<String, dynamic> map, String docId) {
    return TaskModel(
      id: docId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      date: DateTime.parse(map['date']),
      priority: map['priority'] ?? 0,
      isDone: map['isDone'] ?? false,
    );
  }

  // اختياري: تحويل TaskModel ➡️ JSON String
  String toJsonString() => json.encode(toJson());

  // اختياري: إنشاء TaskModel من JSON String
  factory TaskModel.fromJsonString(String source, String docId) =>
      TaskModel.fromJson(json.decode(source), docId);
}
