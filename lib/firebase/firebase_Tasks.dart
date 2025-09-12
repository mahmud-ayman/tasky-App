import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskyy/models/task_model.dart';
import 'package:taskyy/models/user_model.dart';

class FirebaseTasks {
  static CollectionReference<TaskModel> getTasksCollection() {
    return FirebaseFirestore.instance
        .collection('users')
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        ).doc(FirebaseAuth.instance.currentUser!.uid).collection('tasks').withConverter<TaskModel>(
          fromFirestore: (snapshot, options) => TaskModel.fromJson(snapshot.data()!),
          
        );
  }

  static addUser(UserModel user) async {
    var id = FirebaseAuth.instance.currentUser!.uid;
    await getAuthCollection().doc(id).set(user);
  }
}
