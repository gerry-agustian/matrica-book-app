import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/book_entity.dart';
import '../bloc/bloc.dart';
import 'book_form_screen.dart';

class BookListPage extends StatelessWidget {
  const BookListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Buku'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<BookBloc>().add(const LoadBooks());
            },
          ),
        ],
      ),
      body: BlocConsumer<BookBloc, BookState>(
        listener: (context, state) {
          if (state is BookActionSuccess) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
          } else if (state is BookError) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.redAccent,
                  behavior: SnackBarBehavior.floating,
                ),
              );
          }
        },

        buildWhen: (previous, current) =>
            current is BookLoading ||
            current is BookLoaded ||
            current is BookInitial,
        builder: (context, state) {
          if (state is BookInitial) {
            return const Center(
              child: Text('Tekan tombol refresh untuk memuat data'),
            );
          }

          if (state is BookLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is BookLoaded) {
            if (state.books.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.book_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Belum ada buku',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    if (state.isOffline) ...[
                      const SizedBox(height: 8),
                      const Text(
                        'Mode Offline',
                        style: TextStyle(color: Colors.orange),
                      ),
                    ],
                  ],
                ),
              );
            }

            return Column(
              children: [
                if (state.isOffline)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    color: Colors.orange,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.cloud_off, color: Colors.white, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'Mode Offline - Menampilkan data lokal',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Total: ${state.books.length} buku',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    itemCount: state.books.length,
                    itemBuilder: (context, index) {
                      final book = state.books[index];
                      return _BookListItem(
                        book: book,
                        isOffline: state.isOffline,
                      );
                    },
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const BookFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}


class _BookListItem extends StatelessWidget {
  final BookEntity book;
  final bool isOffline;

  const _BookListItem({
    required this.book,
    required this.isOffline,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(book.kodeBuku),
        ),
        title: Text(
          book.judulBuku,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pengarang: ${book.namaPengarang}'),
            Text('Penerbit: ${book.namaPenerbit}'),
            Text('Tahun: ${book.tahunTerbit}'),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'edit') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookFormScreen(book: book),
                ),
              );
            } else if (value == 'delete') {
              _showDeleteConfirmation(context, book);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'edit',
              enabled: !isOffline,
              child: Row(
                children: [
                  const Icon(Icons.edit),
                  const SizedBox(width: 8),
                  Text(isOffline ? 'Edit (Offline)' : 'Edit'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              enabled: !isOffline,
              child: Row(
                children: [
                  const Icon(Icons.delete),
                  const SizedBox(width: 8),
                  Text(isOffline ? 'Hapus (Offline)' : 'Hapus'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, BookEntity book) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Buku'),
        content: Text('Yakin ingin menghapus "${book.judulBuku}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<BookBloc>().add(RemoveBook(book.id));
              Navigator.pop(dialogContext);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
