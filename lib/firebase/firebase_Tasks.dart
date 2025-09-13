import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskyy/models/task_model.dart';
import 'package:taskyy/models/user_model.dart';

abstract class FirebaseTasks {
  // Collection خاصة باليوزرز
  static CollectionReference<UserModel> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection('users')
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
  }

  // Sub-collection خاصة بالـ Tasks لكل يوزر
  static CollectionReference<TaskModel> getTasksCollection() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return getUsersCollection()
        .doc(uid)
        .collection('tasks')
        .withConverter<TaskModel>(
          fromFirestore: (snapshot, _) =>
              TaskModel.fromJson(snapshot.data()!, snapshot.id),
          toFirestore: (task, _) => task.toJson(),
        );
  }

  static Future<void> addTask(TaskModel task) async {
    await getTasksCollection().add(task);
  }

  static Future<void> updateTask(TaskModel task) async {
    await getTasksCollection().doc(task.id).set(task);
  }

  static Future<void> deleteTask(String taskId) async {
    await getTasksCollection().doc(taskId).delete();
  }

  static Future<List<TaskModel>> getAllTasks() async {
    var data = await getTasksCollection().get();
    return data.docs.map((e) => e.data()).toList();
  }
}
