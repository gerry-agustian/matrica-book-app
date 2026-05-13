import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book_model.dart';

abstract class BookRemoteDataSource {
  Future<List<BookModel>> getAllBooks();
  Future<BookModel> getBookById(String id);
  Future<void> addBook(BookModel book);
  Future<void> updateBook(BookModel book);
  Future<void> deleteBook(String id);
}

class BookRemoteDataSourceImpl implements BookRemoteDataSource {
  final FirebaseFirestore firestore;
  final String collectionName;

  BookRemoteDataSourceImpl({
    required this.firestore,
    this.collectionName = 'books',
  });

  @override
  Future<List<BookModel>> getAllBooks() async {
    try {
      final querySnapshot = await firestore
          .collection(collectionName)
          .orderBy('tahunTerbit', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => BookModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get all books from remote: $e');
    }
  }

  @override
  Future<BookModel> getBookById(String id) async {
    try {
      final doc = await firestore.collection(collectionName).doc(id).get();

      if (!doc.exists) {
        throw Exception('Book with id $id not found');
      }

      return BookModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get book by id from remote: $e');
    }
  }

  @override
  Future<void> addBook(BookModel book) async {
    try {
      await firestore
          .collection(collectionName)
          .doc(book.id)
          .set(book.toFirestore());
    } catch (e) {
      throw Exception('Failed to add book to remote: $e');
    }
  }

  @override
  Future<void> updateBook(BookModel book) async {
    try {
      await firestore
          .collection(collectionName)
          .doc(book.id)
          .update(book.toFirestore());
    } catch (e) {
      throw Exception('Failed to update book in remote: $e');
    }
  }

  @override
  Future<void> deleteBook(String id) async {
    try {
      await firestore.collection(collectionName).doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete book from remote: $e');
    }
  }
}
