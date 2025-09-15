import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  // Singleton instance
  static final FirebaseService _instance = FirebaseService._internal();

  // Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Private constructor
  FirebaseService._internal();

  // Factory constructor to return the same instance
  factory FirebaseService() => _instance;

  // Collection reference
  final String collectionLink = 'table_link_ads_dakcha_v4';
  final String collectionAppMode = 'table_mode_ads_dakcha_v4';

  /// CREATE: Add a new document
  Future<void> addDocument(Map<String, dynamic> data, String table) async {
    try {
      data['created_at'] = Timestamp.now();
      await _firestore.collection(table).add(data);
    } catch (e) {
      print("Error adding document: $e");
    }
  }

  /// READ: Get all documents
  Stream<QuerySnapshot> getDocuments(String table) {
    return _firestore.collection(table).snapshots();
  }

  Future<Map<String, dynamic>?> getFirstDocument(String table) async {
    try {
      var snapshot = await _firestore.collection(table).limit(1).get();

      if (snapshot.docs.isEmpty) {
        print("Không có dữ liệu trong bảng $table.");
        return null;
      }

      return snapshot.docs.first.data();
    } catch (e) {
      print("Lỗi khi lấy dữ liệu từ bảng $table: $e");
      return null;
    }
  }

  /// UPDATE: Update a document by ID
  Future<void> updateDocument(String docId, Map<String, dynamic> newData, String table) async {
    try {
      await _firestore.collection(table).doc(docId).update(newData);
    } catch (e) {
      print("Error updating document: $e");
    }
  }

  /// DELETE: Delete a document by ID
  Future<void> deleteDocument(String docId, String table) async {
    try {
      await _firestore.collection(table).doc(docId).delete();
    } catch (e) {
      print("Error deleting document: $e");
    }
  }
}
