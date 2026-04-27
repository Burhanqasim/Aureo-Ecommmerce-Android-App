import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.uid,
    required this.email,
    required this.phone,
    required this.createdAt,
    required this.updatedAt,
});

  Map<String, dynamic> toMap(){
    return {
      "uid": uid,
      "email": email,
      "phone": phone,
      "createdAt": Timestamp.fromDate(createdAt),
      "updatedAt": Timestamp.fromDate(updatedAt),
    };
  }
  factory UserModel.fromMap(Map<String, dynamic> map){
    return UserModel(
      uid: map['uid'] as String,
      email: map["email"] as String,
      phone: map["phone"] as String,
      createdAt: (map["createdAt"] as Timestamp).toDate(),
      updatedAt: (map["updatedAt"] as Timestamp).toDate(),
    );
  }
}