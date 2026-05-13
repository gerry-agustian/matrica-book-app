import 'package:equatable/equatable.dart';

class BookEntity extends Equatable {
  final String id;
  final String kodeBuku;
  final String judulBuku;
  final int tahunTerbit;
  final String namaPenerbit;
  final String namaPengarang;

  const BookEntity({
    required this.id,
    required this.kodeBuku,
    required this.judulBuku,
    required this.tahunTerbit,
    required this.namaPenerbit,
    required this.namaPengarang,
  });

  @override
  List<Object?> get props => [
        id,
        kodeBuku,
        judulBuku,
        tahunTerbit,
        namaPenerbit,
        namaPengarang,
      ];

  BookEntity copyWith({
    String? id,
    String? kodeBuku,
    String? judulBuku,
    int? tahunTerbit,
    String? namaPenerbit,
    String? namaPengarang,
  }) {
    return BookEntity(
      id: id ?? this.id,
      kodeBuku: kodeBuku ?? this.kodeBuku,
      judulBuku: judulBuku ?? this.judulBuku,
      tahunTerbit: tahunTerbit ?? this.tahunTerbit,
      namaPenerbit: namaPenerbit ?? this.namaPenerbit,
      namaPengarang: namaPengarang ?? this.namaPengarang,
    );
  }

  @override
  String toString() {
    return 'BookEntity(id: $id, kodeBuku: $kodeBuku, judulBuku: $judulBuku, tahunTerbit: $tahunTerbit, namaPenerbit: $namaPenerbit, namaPengarang: $namaPengarang)';
  }
}
