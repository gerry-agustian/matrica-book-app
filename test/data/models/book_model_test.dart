import 'package:flutter_test/flutter_test.dart';
import 'package:matrica_book_app/data/models/book_model.dart';
import 'package:matrica_book_app/domain/entities/book_entity.dart';

void main() {
  group('BookModel', () {
    const testBookModel = BookModel(
      id: 'test_001',
      kodeBuku: 'BK001',
      judulBuku: 'Belajar Flutter',
      tahunTerbit: 2024,
      namaPenerbit: 'Penerbit Teknologi',
      namaPengarang: 'John Doe',
    );

    final testJson = {
      'id': 'test_001',
      'kodeBuku': 'BK001',
      'judulBuku': 'Belajar Flutter',
      'tahunTerbit': 2024,
      'namaPenerbit': 'Penerbit Teknologi',
      'namaPengarang': 'John Doe',
    };

    final testFirestoreMap = {
      'kodeBuku': 'BK001',
      'judulBuku': 'Belajar Flutter',
      'tahunTerbit': 2024,
      'namaPenerbit': 'Penerbit Teknologi',
      'namaPengarang': 'John Doe',
    };

    test('should be a subclass of BookEntity', () {
      expect(testBookModel, isA<BookEntity>());
    });

    group('fromJson', () {
      test('should return a valid BookModel from JSON', () {
        // Act
        final result = BookModel.fromJson(testJson);

        // Assert
        expect(result, equals(testBookModel));
        expect(result.id, 'test_001');
        expect(result.kodeBuku, 'BK001');
        expect(result.judulBuku, 'Belajar Flutter');
        expect(result.tahunTerbit, 2024);
        expect(result.namaPenerbit, 'Penerbit Teknologi');
        expect(result.namaPengarang, 'John Doe');
      });

      test('should handle missing fields with default values', () {
        // Arrange
        final incompleteJson = <String, dynamic>{};

        // Act
        final result = BookModel.fromJson(incompleteJson);

        // Assert
        expect(result.id, '');
        expect(result.kodeBuku, '');
        expect(result.judulBuku, '');
        expect(result.tahunTerbit, 0);
        expect(result.namaPenerbit, '');
        expect(result.namaPengarang, '');
      });
    });

    group('toJson', () {
      test('should return a JSON map containing proper data', () {
        // Act
        final result = testBookModel.toJson();

        // Assert
        expect(result, equals(testJson));
        expect(result['id'], 'test_001');
        expect(result['kodeBuku'], 'BK001');
        expect(result['judulBuku'], 'Belajar Flutter');
        expect(result['tahunTerbit'], 2024);
        expect(result['namaPenerbit'], 'Penerbit Teknologi');
        expect(result['namaPengarang'], 'John Doe');
      });
    });

    group('toFirestore', () {
      test('should return a map without id field', () {
        // Act
        final result = testBookModel.toFirestore();

        // Assert
        expect(result, equals(testFirestoreMap));
        expect(result.containsKey('id'), false);
        expect(result['kodeBuku'], 'BK001');
        expect(result['judulBuku'], 'Belajar Flutter');
        expect(result['tahunTerbit'], 2024);
        expect(result['namaPenerbit'], 'Penerbit Teknologi');
        expect(result['namaPengarang'], 'John Doe');
      });
    });

    group('fromEntity', () {
      test('should create BookModel from BookEntity', () {
        // Arrange
        const entity = BookEntity(
          id: 'entity_001',
          kodeBuku: 'BK002',
          judulBuku: 'Test Entity',
          tahunTerbit: 2023,
          namaPenerbit: 'Entity Publisher',
          namaPengarang: 'Entity Author',
        );

        // Act
        final result = BookModel.fromEntity(entity);

        // Assert
        expect(result, isA<BookModel>());
        expect(result.id, entity.id);
        expect(result.kodeBuku, entity.kodeBuku);
        expect(result.judulBuku, entity.judulBuku);
        expect(result.tahunTerbit, entity.tahunTerbit);
        expect(result.namaPenerbit, entity.namaPenerbit);
        expect(result.namaPengarang, entity.namaPengarang);
      });
    });

    group('toEntity', () {
      test('should convert BookModel to BookEntity', () {
        // Act
        final result = testBookModel.toEntity();

        // Assert
        expect(result, isA<BookEntity>());
        expect(result.id, testBookModel.id);
        expect(result.kodeBuku, testBookModel.kodeBuku);
        expect(result.judulBuku, testBookModel.judulBuku);
        expect(result.tahunTerbit, testBookModel.tahunTerbit);
        expect(result.namaPenerbit, testBookModel.namaPenerbit);
        expect(result.namaPengarang, testBookModel.namaPengarang);
      });
    });

    group('copyWith', () {
      test('should return a new instance with updated values', () {
        // Act
        final result = testBookModel.copyWith(
          judulBuku: 'Updated Title',
          tahunTerbit: 2025,
        );

        // Assert
        expect(result.id, testBookModel.id);
        expect(result.kodeBuku, testBookModel.kodeBuku);
        expect(result.judulBuku, 'Updated Title');
        expect(result.tahunTerbit, 2025);
        expect(result.namaPenerbit, testBookModel.namaPenerbit);
        expect(result.namaPengarang, testBookModel.namaPengarang);
      });

      test('should return same values when no parameters provided', () {
        // Act
        final result = testBookModel.copyWith();

        // Assert
        expect(result, equals(testBookModel));
      });
    });

    group('Equatable', () {
      test('should return true when comparing two identical BookModels', () {
        // Arrange
        const book1 = BookModel(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Belajar Flutter',
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        const book2 = BookModel(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Belajar Flutter',
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        // Assert
        expect(book1, equals(book2));
        expect(book1.hashCode, equals(book2.hashCode));
      });

      test('should return false when comparing different BookModels', () {
        // Arrange
        const book1 = BookModel(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Belajar Flutter',
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        const book2 = BookModel(
          id: 'test_002',
          kodeBuku: 'BK002',
          judulBuku: 'Different Book',
          tahunTerbit: 2023,
          namaPenerbit: 'Different Publisher',
          namaPengarang: 'Jane Doe',
        );

        // Assert
        expect(book1, isNot(equals(book2)));
        expect(book1.hashCode, isNot(equals(book2.hashCode)));
      });
    });
  });
}
