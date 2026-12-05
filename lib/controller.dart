import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference usersCollection = FirebaseFirestore.instance.collection('users');

  // Mengambil semua data users secara real-time (Stream)
  Stream<QuerySnapshot> StreamUsers() {
    // Mengurutkan berdasarkan waktu pembuatan terbaru
    return usersCollection.orderBy('createdAt', descending: true).snapshots();
  }

  // Menambahkan data users ke dalam database
  Future<void> createUsers(String name, String description) async {
    await usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(), // Menyimpan timestamp server saat data dibuat
    });
  }

  Future<void> updateUsers(String docId, String name, String description) async {
    await usersCollection.doc(docId).update({
      'name': name,
      'description': description,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteUsers(String docId) async {
    await usersCollection.doc(docId).delete();
  }
}