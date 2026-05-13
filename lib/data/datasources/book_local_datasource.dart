import 'package:hive/hive.dart';
import '../models/book_model.dart';
import '../models/book_model_hive.dart';

abstract class BookLocalDataSource {
  Future<void> saveBooks(List<BookModel> books);
  Future<List<BookModel>> getBooks();
  Future<void> clearBooks();
}

class BookLocalDataSourceImpl implements BookLocalDataSource {
  final Box<BookModelHive> box;

  BookLocalDataSourceImpl({required this.box});

  @override
  Future<void> saveBooks(List<BookModel> books) async {
    try {
      await box.clear();

      final hiveBooks = books.map((book) => BookModelHive.fromBookModel(book)).toList();
      for (var i = 0; i < hiveBooks.length; i++) {
        await box.put(i, hiveBooks[i]);
      }
    } catch (e) {
      throw Exception('Failed to save books to local storage: $e');
    }
  }

  @override
  Future<List<BookModel>> getBooks() async {
    try {
      final hiveBooks = box.values.toList();
      
      final books = hiveBooks.map((hiveBook) => hiveBook.toBookModel()).toList();
      
      books.sort((a, b) => b.tahunTerbit.compareTo(a.tahunTerbit));
      
      return books;
    } catch (e) {
      throw Exception('Failed to get books from local storage: $e');
    }
  }

  @override
  Future<void> clearBooks() async {
    try {
      await box.clear();
    } catch (e) {
      throw Exception('Failed to clear books from local storage: $e');
    }
  }
}
