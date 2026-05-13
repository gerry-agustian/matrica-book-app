import 'package:flutter_test/flutter_test.dart';
import 'package:matrica_book_app/domain/entities/book_entity.dart';

void main() {
  group('BookEntity', () {
    const testBookEntity = BookEntity(
      id: 'test_001',
      kodeBuku: 'BK001',
      judulBuku: 'Belajar Flutter',
      tahunTerbit: 2024,
      namaPenerbit: 'Penerbit Teknologi',
      namaPengarang: 'John Doe',
    );

    test('should create a valid BookEntity instance', () {
      // Assert
      expect(testBookEntity.id, 'test_001');
      expect(testBookEntity.kodeBuku, 'BK001');
      expect(testBookEntity.judulBuku, 'Belajar Flutter');
      expect(testBookEntity.tahunTerbit, 2024);
      expect(testBookEntity.namaPenerbit, 'Penerbit Teknologi');
      expect(testBookEntity.namaPengarang, 'John Doe');
    });

    group('copyWith', () {
      test('should return a new instance with updated values', () {
        // Act
        final result = testBookEntity.copyWith(
          judulBuku: 'Updated Title',
          tahunTerbit: 2025,
        );

        // Assert
        expect(result.id, testBookEntity.id);
        expect(result.kodeBuku, testBookEntity.kodeBuku);
        expect(result.judulBuku, 'Updated Title');
        expect(result.tahunTerbit, 2025);
        expect(result.namaPenerbit, testBookEntity.namaPenerbit);
        expect(result.namaPengarang, testBookEntity.namaPengarang);
      });

      test('should return same values when no parameters provided', () {
        // Act
        final result = testBookEntity.copyWith();

        // Assert
        expect(result, equals(testBookEntity));
      });

      test('should update all fields when all parameters provided', () {
        // Act
        final result = testBookEntity.copyWith(
          id: 'new_001',
          kodeBuku: 'BK999',
          judulBuku: 'New Title',
          tahunTerbit: 2025,
          namaPenerbit: 'New Publisher',
          namaPengarang: 'New Author',
        );

        // Assert
        expect(result.id, 'new_001');
        expect(result.kodeBuku, 'BK999');
        expect(result.judulBuku, 'New Title');
        expect(result.tahunTerbit, 2025);
        expect(result.namaPenerbit, 'New Publisher');
        expect(result.namaPengarang, 'New Author');
      });
    });

    group('Equatable', () {
      test('should return true when comparing two identical BookEntities', () {
        // Arrange
        const book1 = BookEntity(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Belajar Flutter',
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        const book2 = BookEntity(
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

      test('should return false when comparing different BookEntities', () {
        // Arrange
        const book1 = BookEntity(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Belajar Flutter',
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        const book2 = BookEntity(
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

      test('should detect difference when only one field is different', () {
        // Arrange
        const book1 = BookEntity(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Belajar Flutter',
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        const book2 = BookEntity(
          id: 'test_001',
          kodeBuku: 'BK001',
          judulBuku: 'Different Title', // Only this field is different
          tahunTerbit: 2024,
          namaPenerbit: 'Penerbit Teknologi',
          namaPengarang: 'John Doe',
        );

        // Assert
        expect(book1, isNot(equals(book2)));
      });
    });

    group('toString', () {
      test('should return a string representation of BookEntity', () {
        // Act
        final result = testBookEntity.toString();

        // Assert
        expect(result, contains('BookEntity'));
        expect(result, contains('id: test_001'));
        expect(result, contains('kodeBuku: BK001'));
        expect(result, contains('judulBuku: Belajar Flutter'));
        expect(result, contains('tahunTerbit: 2024'));
        expect(result, contains('namaPenerbit: Penerbit Teknologi'));
        expect(result, contains('namaPengarang: John Doe'));
      });
    });

    group('props', () {
      test('should contain all properties', () {
        // Act
        final props = testBookEntity.props;

        // Assert
        expect(props.length, 6);
        expect(props, contains('test_001'));
        expect(props, contains('BK001'));
        expect(props, contains('Belajar Flutter'));
        expect(props, contains(2024));
        expect(props, contains('Penerbit Teknologi'));
        expect(props, contains('John Doe'));
      });
    });
  });
}
