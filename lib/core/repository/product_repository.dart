import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/product_model.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = "products";

  Future<List<Product>> getAllProducts() async {
    try{
      final querySnapshot = await _firestore.collection(_collectionName).orderBy('createdAt', descending: true).get();
      return querySnapshot.docs.map((doc) => Product.fromJson(doc.data(), doc.id)).toList();
    } catch (e) {
      throw Exception("Failed to Fetch Products :$e");
    }
  }

  // Add a new product
  Future<String> addProduct(Product product) async {
    try {
      final docRef = await _firestore.collection(_collectionName).add(product.toJson());
      return docRef.id;
    } catch (e){
      throw Exception("Failed to add Product : $e");
    }
  }

  // Pagination Function (Get Product with pagination)
  Future<int> getTotalCount({String? category}) async {
    try{
      Query query = _firestore.collection(_collectionName);
      if(category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }
        final snapshot = await query.get();
        return snapshot.docs.length;

    } catch (e) {
      throw Exception("Failed to get product count $e");
    }
  }

  Future<Map<String, dynamic>> getProductWithPagination({
    required int page,
    required int pageSize,
    String? category
  }) async {
    try {
      // for understanding
      // CollectionReference _collectionRef = _firestore.collection(_collectionName);
      // build base query
      Query query = _firestore.collection(_collectionName);

      if(category != null && category.isNotEmpty) {
        query = query.where('category', isEqualTo: category);
      }


      // order by data creation
      query = query.orderBy('createdAt', descending: true);

      //  calculate offset
      final offset = (page - 1) * pageSize;
      // query = query.startAfterDocument(offset); // recommended by AI


      // Get total count first
      final totalCount = await getTotalCount(category: category);

      Query paginatedQuery = _firestore.collection(_collectionName);
      if(category != null && category.isNotEmpty) {
        paginatedQuery = paginatedQuery.where('category', isEqualTo: category);
      }
      paginatedQuery= paginatedQuery.
      orderBy('createdAt', descending: true).
      limit(page * pageSize);

      final allSnapshot = await paginatedQuery.get();
      final documents = allSnapshot.docs;

      List<Product> product = [];
      for (int i = offset; i < documents.length && i < offset + pageSize; i++) {
        product.add(Product.fromJson(documents[i].data() as Map<String, dynamic>, documents[i].id));
      }

      final totalPages = (totalCount / pageSize).ceil();

      return {
        "products" : product,
        "currentPage": page,
        "totalPages" : totalPages,
        "totalCount" : totalCount,
        "hasMore" : page < totalPages,
      };
    } catch (e) {
      throw Exception("Failed to fetch paginated product $e");
    }
  }

  // Get a Single Product by Id
  Future<Product?> getProductById(String productId) async {
    try{
      final docSnapshot = await _firestore.collection(_collectionName).doc(productId).get();
      if(docSnapshot.exists) {
        return Product.fromJson(docSnapshot.data() as Map<String, dynamic>, docSnapshot.id);
      } else {
        return null;
      }
    } catch (e) {
      throw Exception("Failed to fetch Product");
    }
  }

}
