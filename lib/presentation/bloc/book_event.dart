import 'package:equatable/equatable.dart';
import '../../domain/entities/book_entity.dart';

sealed class BookEvent extends Equatable {
  const BookEvent();

  @override
  List<Object?> get props => [];
}

class LoadBooks extends BookEvent {
  const LoadBooks();
}

class AddBook extends BookEvent {
  final BookEntity book;

  const AddBook(this.book);

  @override
  List<Object?> get props => [book];
}

class EditBook extends BookEvent {
  final BookEntity book;

  const EditBook(this.book);

  @override
  List<Object?> get props => [book];
}

class RemoveBook extends BookEvent {
  final String bookId;

  const RemoveBook(this.bookId);

  @override
  List<Object?> get props => [bookId];
}
