import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import '/core/model/order_model.dart' as models;

class OrderRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user ID
  String? get _userID => _auth.currentUser?.uid;

  // Collection Refrence
  CollectionReference get _ordersCollection => _firestore.collection("orders");

  // Create a new order
  Future<String> createOrder(models.Order order) async {
    try{
      final docRef = await _ordersCollection.add(order.toJson());
      return docRef.id;
    } catch(e) {
      throw Exception("Failed to create order $e");
    }
  }

  // Get all orders for current user
  Future<List<models.Order>> getUserOrders() async {
    if(_userID == null) throw Exception("User not logged in");
    try {
      final snapshot = await _ordersCollection.
      where("userId", isEqualTo: _userID).
      orderBy('createdAt',descending: true).
      get();
      return snapshot.docs.map((doc) => models.Order.fromJson(doc.data() as Map<String, dynamic>, doc.id)).toList();
    } catch (e) {
      throw Exception("Failed to fetch orders: $e");
    }
  }

  // Get a single order by ID
  Future<models.Order?> getOrderbyId(String orderId) async {
    try {
      final doc = await _ordersCollection.doc(orderId).get();
      // if (doc.exists) return null;
      if (!doc.exists) return null;
      return models.Order.fromJson(doc.data() as Map<String, dynamic>, doc.id);
    } catch (e){
      throw Exception("Failed to fetch order $e");
    }
  }
}