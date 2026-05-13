import 'package:equatable/equatable.dart';
import '../../domain/entities/book_entity.dart';

sealed class BookState extends Equatable {
  const BookState();

  @override
  List<Object?> get props => [];
}

class BookInitial extends BookState {
  const BookInitial();
}

class BookLoading extends BookState {
  const BookLoading();
}

class BookLoaded extends BookState {
  final List<BookEntity> books;
  final bool isOffline;

  const BookLoaded({
    required this.books,
    this.isOffline = false,
  });

  @override
  List<Object?> get props => [books, isOffline];

  BookLoaded copyWith({
    List<BookEntity>? books,
    bool? isOffline,
  }) {
    return BookLoaded(
      books: books ?? this.books,
      isOffline: isOffline ?? this.isOffline,
    );
  }
}

class BookActionSuccess extends BookState {
  final String message;

  const BookActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class BookError extends BookState {
  final String message;

  const BookError(this.message);

  @override
  List<Object?> get props => [message];
}
