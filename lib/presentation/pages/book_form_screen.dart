import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/book_entity.dart';
import '../bloc/bloc.dart';

class BookFormScreen extends StatefulWidget {
  final BookEntity? book;

  const BookFormScreen({
    super.key,
    this.book,
  });

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _kodeBukuController = TextEditingController();
  final _judulBukuController = TextEditingController();
  final _tahunTerbitController = TextEditingController();
  final _namaPenerbitController = TextEditingController();
  final _namaPengarangController = TextEditingController();

  bool get isEditMode => widget.book != null;

  @override
  void initState() {
    super.initState();

    if (isEditMode) {
      _kodeBukuController.text = widget.book!.kodeBuku;
      _judulBukuController.text = widget.book!.judulBuku;
      _tahunTerbitController.text = widget.book!.tahunTerbit.toString();
      _namaPenerbitController.text = widget.book!.namaPenerbit;
      _namaPengarangController.text = widget.book!.namaPengarang;
    }
  }

  @override
  void dispose() {
    _kodeBukuController.dispose();
    _judulBukuController.dispose();
    _tahunTerbitController.dispose();
    _namaPenerbitController.dispose();
    _namaPengarangController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState?.validate() ?? false) {
      final bookData = BookEntity(
        id: isEditMode
            ? widget.book!.id
            : 'book_${DateTime.now().millisecondsSinceEpoch}',
        kodeBuku: _kodeBukuController.text.trim(),
        judulBuku: _judulBukuController.text.trim(),
        tahunTerbit: int.parse(_tahunTerbitController.text.trim()),
        namaPenerbit: _namaPenerbitController.text.trim(),
        namaPengarang: _namaPengarangController.text.trim(),
      );

      if (isEditMode) {
        context.read<BookBloc>().add(EditBook(bookData));
      } else {
        context.read<BookBloc>().add(AddBook(bookData));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookBloc, BookState>(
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
          Navigator.of(context).pop();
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
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditMode ? 'Edit Buku' : 'Tambah Buku'),
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _kodeBukuController,
                  decoration: InputDecoration(
                    labelText: 'Kode Buku',
                    hintText: 'Contoh: BK001',
                    prefixIcon: const Icon(Icons.qr_code),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  textCapitalization: TextCapitalization.characters,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Kode buku wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _judulBukuController,
                  decoration: InputDecoration(
                    labelText: 'Judul Buku',
                    hintText: 'Contoh: Belajar Flutter',
                    prefixIcon: const Icon(Icons.book),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Judul buku wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _tahunTerbitController,
                  decoration: InputDecoration(
                    labelText: 'Tahun Terbit',
                    hintText: 'Contoh: 2024',
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Tahun terbit wajib diisi';
                    }
                    final year = int.tryParse(value.trim());
                    if (year == null) {
                      return 'Tahun terbit harus berupa angka';
                    }
                    if (year < 1000 || year > DateTime.now().year + 1) {
                      return 'Tahun terbit tidak valid';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _namaPenerbitController,
                  decoration: InputDecoration(
                    labelText: 'Nama Penerbit',
                    hintText: 'Contoh: Gramedia',
                    prefixIcon: const Icon(Icons.business),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama penerbit wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _namaPengarangController,
                  decoration: InputDecoration(
                    labelText: 'Nama Pengarang',
                    hintText: 'Contoh: John Doe',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama pengarang wajib diisi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                BlocBuilder<BookBloc, BookState>(
                  buildWhen: (_, current) =>
                      current is BookLoading || current is BookLoaded,
                  builder: (context, state) {
                    final isLoading = state is BookLoading;
                    return ElevatedButton(
                      onPressed: isLoading ? null : _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              isEditMode ? 'Update Buku' : 'Simpan Buku',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    );
                  },
                ),
                const SizedBox(height: 16),

                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Batal',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
