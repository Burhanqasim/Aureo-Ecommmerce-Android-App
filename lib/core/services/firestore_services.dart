import 'package:cloud_firestore/cloud_firestore.dart';

import '../../features/auth/models/user_model.dart';

class FireStoreService {
  static final FireStoreService _instance = FireStoreService._internal();
  factory FireStoreService() => _instance;
  FireStoreService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get userCollection => _firestore.collection('users');
  Future<void> saveUserData(UserModel user) async {
    try{
      await userCollection.doc(user.uid).set(user.toMap());
    } catch (e) {
      throw Exception("Failed to user data: $e");
    }

  }

}