import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavouriteRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = "favourites";
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user Id
  String? get _userId => _auth.currentUser?.uid;

  //Collection Path favourites/user_id/products/

  CollectionReference _getUserFavouriteCollection(){
    if (_userId == null) throw Exception("User not authenticated");
    return _firestore.collection(_collectionName).doc(_userId).collection('products');
  }

  // Add product to Favourite
Future<void> addToFavorites(String productId) async {
 try {
   await _getUserFavouriteCollection().doc(productId).set({
     "productId": productId,
     "addedAt": FieldValue.serverTimestamp(),
   });
 }  catch (e) {
   throw Exception("Failed to add product to favourite: $e");
 }
}

// Remove a product from favourite
Future<void> removeFromFavourites(String productId) async {
    try {
      await _getUserFavouriteCollection().doc(productId).delete();
    } catch (e) {
      throw Exception("Failed to remove product from favourites: $e");
    }
}

// Get all favourite  productID for current user
Future<List<String>> getFavouriteProductsIds() async {
    try {
      final snapshot = await _getUserFavouriteCollection().get();
      return snapshot.docs.map((doc)=> doc.id).toList();
    } catch (e) {
      throw Exception("Failed to get favourite product Ids $e");
    }
}

// check if product is favourite
Future<bool> isFavourite(String productId) async {
    try {
      final snapshot = await _getUserFavouriteCollection().doc(productId).get();
      return snapshot.exists;
    } catch (e) {
      return false;
    }
}
}