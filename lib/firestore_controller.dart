import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreController {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot> streamUsers() {
    return users.snapshots();
  }

  Future<void> createUsers(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}