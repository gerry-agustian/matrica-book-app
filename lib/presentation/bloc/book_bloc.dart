import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../data/repositories/book_repository_impl.dart';
import 'book_event.dart';
import 'book_state.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final BookRepository repository;
  final InternetConnectionChecker connectionChecker;

  BookBloc({
    required this.repository,
    required this.connectionChecker,
  }) : super(const BookInitial()) {
    on<LoadBooks>(_onLoadBooks);
    on<AddBook>(_onAddBook);
    on<EditBook>(_onEditBook);
    on<RemoveBook>(_onRemoveBook);
  }


  Future<void> _onLoadBooks(
    LoadBooks event,
    Emitter<BookState> emit,
  ) async {
    emit(const BookLoading());

    try {
      final hasInternet = await connectionChecker.hasConnection;
      final books = await repository.getBooks();

      emit(BookLoaded(
        books: books,
        isOffline: !hasInternet,
      ));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }


  Future<void> _onAddBook(
    AddBook event,
    Emitter<BookState> emit,
  ) async {
    emit(const BookLoading());

    try {
      await repository.addBook(event.book);
      emit(const BookActionSuccess('Buku berhasil ditambahkan'));

      final hasInternet = await connectionChecker.hasConnection;
      final books = await repository.getBooks();

      emit(BookLoaded(
        books: books,
        isOffline: !hasInternet,
      ));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }


  Future<void> _onEditBook(
    EditBook event,
    Emitter<BookState> emit,
  ) async {
    emit(const BookLoading());

    try {
      await repository.updateBook(event.book);

      emit(const BookActionSuccess('Buku berhasil diperbarui'));

      final hasInternet = await connectionChecker.hasConnection;
      final books = await repository.getBooks();

      emit(BookLoaded(
        books: books,
        isOffline: !hasInternet,
      ));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }


  Future<void> _onRemoveBook(
    RemoveBook event,
    Emitter<BookState> emit,
  ) async {
    emit(const BookLoading());

    try {
      await repository.deleteBook(event.bookId);

      emit(const BookActionSuccess('Buku berhasil dihapus'));

      final hasInternet = await connectionChecker.hasConnection;
      final books = await repository.getBooks();

      emit(BookLoaded(
        books: books,
        isOffline: !hasInternet,
      ));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }
}
