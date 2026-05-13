import 'package:hive/hive.dart';
import 'book_model.dart';

class BookModelHive extends HiveObject {
  String id;
  String kodeBuku;
  String judulBuku;
  int tahunTerbit;
  String namaPenerbit;
  String namaPengarang;

  BookModelHive({
    required this.id,
    required this.kodeBuku,
    required this.judulBuku,
    required this.tahunTerbit,
    required this.namaPenerbit,
    required this.namaPengarang,
  });

  factory BookModelHive.fromBookModel(BookModel model) {
    return BookModelHive(
      id: model.id,
      kodeBuku: model.kodeBuku,
      judulBuku: model.judulBuku,
      tahunTerbit: model.tahunTerbit,
      namaPenerbit: model.namaPenerbit,
      namaPengarang: model.namaPengarang,
    );
  }

  BookModel toBookModel() {
    return BookModel(
      id: id,
      kodeBuku: kodeBuku,
      judulBuku: judulBuku,
      tahunTerbit: tahunTerbit,
      namaPenerbit: namaPenerbit,
      namaPengarang: namaPengarang,
    );
  }
}

class BookModelHiveAdapter extends TypeAdapter<BookModelHive> {
  @override
  final int typeId = 0;

  @override
  BookModelHive read(BinaryReader reader) {
    return BookModelHive(
      id: reader.readString(),
      kodeBuku: reader.readString(),
      judulBuku: reader.readString(),
      tahunTerbit: reader.readInt(),
      namaPenerbit: reader.readString(),
      namaPengarang: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, BookModelHive obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.kodeBuku);
    writer.writeString(obj.judulBuku);
    writer.writeInt(obj.tahunTerbit);
    writer.writeString(obj.namaPenerbit);
    writer.writeString(obj.namaPengarang);
  }
}
