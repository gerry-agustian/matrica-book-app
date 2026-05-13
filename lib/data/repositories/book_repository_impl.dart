import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../domain/entities/book_entity.dart';
import '../datasources/book_remote_datasource.dart';
import '../datasources/book_local_datasource.dart';
import '../models/book_model.dart';

abstract class BookRepository {
  Future<List<BookEntity>> getBooks();
  Future<BookEntity?> getBookById(String id);
  Future<void> addBook(BookEntity book);
  Future<void> updateBook(BookEntity book);
  Future<void> deleteBook(String id);
}

class BookRepositoryImpl implements BookRepository {
  final BookRemoteDataSource remoteDataSource;
  final BookLocalDataSource localDataSource;
  final InternetConnectionChecker connectionChecker;

  BookRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.connectionChecker,
  });

  @override
  Future<List<BookEntity>> getBooks() async {
    try {
      final hasInternet = await connectionChecker.hasConnection;

      if (hasInternet) {
        final remoteBooks = await remoteDataSource.getAllBooks();
        await localDataSource.saveBooks(remoteBooks);
        return remoteBooks.map((model) => model.toEntity()).toList();
      } else {
        final localBooks = await localDataSource.getBooks();
        return localBooks.map((model) => model.toEntity()).toList();
      }
    } catch (e) {
      try {
        final localBooks = await localDataSource.getBooks();
        return localBooks.map((model) => model.toEntity()).toList();
      } catch (localError) {
        throw Exception('Failed to get books: $e');
      }
    }
  }

  @override
  Future<BookEntity?> getBookById(String id) async {
    try {
      final hasInternet = await connectionChecker.hasConnection;

      if (hasInternet) {
        final book = await remoteDataSource.getBookById(id);
        return book.toEntity();
      } else {
        final localBooks = await localDataSource.getBooks();
        try {
          final book = localBooks.firstWhere((b) => b.id == id);
          return book.toEntity();
        } catch (e) {
          return null;
        }
      }
    } catch (e) {
      try {
        final localBooks = await localDataSource.getBooks();
        final book = localBooks.firstWhere((b) => b.id == id);
        return book.toEntity();
      } catch (_) {
        return null;
      }
    }
  }

  @override
  Future<void> addBook(BookEntity book) async {
    try {
      final hasInternet = await connectionChecker.hasConnection;

      if (hasInternet) {
        final bookModel = BookModel.fromEntity(book);
        await remoteDataSource.addBook(bookModel);

        final remoteBooks = await remoteDataSource.getAllBooks();
        await localDataSource.saveBooks(remoteBooks);
      } else {
        throw Exception('No internet connection. Cannot add book.');
      }
    } catch (e) {
      throw Exception('Failed to add book: $e');
    }
  }

  @override
  Future<void> updateBook(BookEntity book) async {
    try {
      final hasInternet = await connectionChecker.hasConnection;

      if (hasInternet) {
        final bookModel = BookModel.fromEntity(book);
        await remoteDataSource.updateBook(bookModel);

        final remoteBooks = await remoteDataSource.getAllBooks();
        await localDataSource.saveBooks(remoteBooks);
      } else {
        throw Exception('No internet connection. Cannot update book.');
      }
    } catch (e) {
      throw Exception('Failed to update book: $e');
    }
  }

  @override
  Future<void> deleteBook(String id) async {
    try {
      final hasInternet = await connectionChecker.hasConnection;

      if (hasInternet) {
        await remoteDataSource.deleteBook(id);

        final remoteBooks = await remoteDataSource.getAllBooks();
        await localDataSource.saveBooks(remoteBooks);
      } else {
        throw Exception('No internet connection. Cannot delete book.');
      }
    } catch (e) {
      throw Exception('Failed to delete book: $e');
    }
  }
}
