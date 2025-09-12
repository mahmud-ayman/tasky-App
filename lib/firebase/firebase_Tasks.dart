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
          fromFirestore: (snapshot, _) =>
              UserModel.fromJson(snapshot.data()!),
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

  // إضافة تاسك
  static Future<void> addTask(TaskModel task) {
    return getTasksCollection().add(task);
  }

  // تحديث تاسك
  static Future<void> updateTask(TaskModel task) {
    return getTasksCollection().doc(task.id).set(task);
  }

  // حذف تاسك
  static Future<void> deleteTask(String taskId) {
    return getTasksCollection().doc(taskId).delete();
  }

  // جلب كل التاسكات كـ Stream
  static Stream<QuerySnapshot<TaskModel>> getAllTasks() {
    return getTasksCollection().snapshots();
  }
}
