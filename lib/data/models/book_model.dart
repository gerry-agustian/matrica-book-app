import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/book_entity.dart';

class BookModel extends BookEntity {
  const BookModel({
    required super.id,
    required super.kodeBuku,
    required super.judulBuku,
    required super.tahunTerbit,
    required super.namaPenerbit,
    required super.namaPengarang,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'] as String? ?? '',
      kodeBuku: json['kodeBuku'] as String? ?? '',
      judulBuku: json['judulBuku'] as String? ?? '',
      tahunTerbit: json['tahunTerbit'] as int? ?? 0,
      namaPenerbit: json['namaPenerbit'] as String? ?? '',
      namaPengarang: json['namaPengarang'] as String? ?? '',
    );
  }

  factory BookModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BookModel(
      id: doc.id,
      kodeBuku: data['kodeBuku'] as String? ?? '',
      judulBuku: data['judulBuku'] as String? ?? '',
      tahunTerbit: data['tahunTerbit'] as int? ?? 0,
      namaPenerbit: data['namaPenerbit'] as String? ?? '',
      namaPengarang: data['namaPengarang'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kodeBuku': kodeBuku,
      'judulBuku': judulBuku,
      'tahunTerbit': tahunTerbit,
      'namaPenerbit': namaPenerbit,
      'namaPengarang': namaPengarang,
    };
  }

  Map<String, dynamic> toFirestore() {
    return {
      'kodeBuku': kodeBuku,
      'judulBuku': judulBuku,
      'tahunTerbit': tahunTerbit,
      'namaPenerbit': namaPenerbit,
      'namaPengarang': namaPengarang,
    };
  }

  factory BookModel.fromEntity(BookEntity entity) {
    return BookModel(
      id: entity.id,
      kodeBuku: entity.kodeBuku,
      judulBuku: entity.judulBuku,
      tahunTerbit: entity.tahunTerbit,
      namaPenerbit: entity.namaPenerbit,
      namaPengarang: entity.namaPengarang,
    );
  }

  BookEntity toEntity() {
    return BookEntity(
      id: id,
      kodeBuku: kodeBuku,
      judulBuku: judulBuku,
      tahunTerbit: tahunTerbit,
      namaPenerbit: namaPenerbit,
      namaPengarang: namaPengarang,
    );
  }

  @override
  BookModel copyWith({
    String? id,
    String? kodeBuku,
    String? judulBuku,
    int? tahunTerbit,
    String? namaPenerbit,
    String? namaPengarang,
  }) {
    return BookModel(
      id: id ?? this.id,
      kodeBuku: kodeBuku ?? this.kodeBuku,
      judulBuku: judulBuku ?? this.judulBuku,
      tahunTerbit: tahunTerbit ?? this.tahunTerbit,
      namaPenerbit: namaPenerbit ?? this.namaPenerbit,
      namaPengarang: namaPengarang ?? this.namaPengarang,
    );
  }
}
