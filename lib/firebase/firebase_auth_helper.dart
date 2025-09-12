import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskyy/models/user_model.dart';

class FirebaseAuthHelper {
  static CollectionReference<UserModel> getAuthCollection() {
    return FirebaseFirestore.instance
        .collection('users')
        .withConverter<UserModel>(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
  }

  static addUser(UserModel user) async {
    var id = FirebaseAuth.instance.currentUser!.uid;
    await getAuthCollection().doc(id).set(user);
  }
}
