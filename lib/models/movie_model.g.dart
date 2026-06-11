// GENERATED CODE - DO NOT MODIFY BY HAND
// Bu dosya Hive veritabanı için otomatik olarak üretilmiştir.
// hive_generator paketi tarafından oluşturulur.
// Komutu: flutter packages pub run build_runner build

part of 'movie_model.dart';

/// ============================================================================
/// MovieModelAdapter - Hive Veritabanı Adaptörü
/// ============================================================================
/// Bu sınıf, [MovieModel] nesnesinin Hive veritabanında okunup
/// yazılabilmesi için gerekli serileştirme (serialization) ve
/// deserileştirme (deserialization) işlemlerini gerçekleştirir.
///
/// TypeAdapter, Hive'ın özel nesneleri binary formatta saklayabilmesi
/// için gereklidir. Her alan bir [HiveField] index'i ile eşleştirilir.
class MovieModelAdapter extends TypeAdapter<MovieModel> {
  /// typeId: Bu adaptörün benzersiz kimlik numarasıdır.
  /// Her model sınıfı için farklı bir typeId kullanılmalıdır.
  /// MovieModel için typeId = 0 olarak belirlenmiştir.
  @override
  final int typeId = 0;

  /// =========================================================================
  /// read - Hive'dan Veri Okuma (Deserialization)
  /// =========================================================================
  /// Hive veritabanından binary veriyi okuyarak bir [MovieModel]
  /// nesnesine dönüştürür. Her alan, yazma sırasında kullanılan
  /// aynı index sırasıyla okunur.
  ///
  /// [reader] parametresi: Hive'ın binary okuyucu nesnesi
  @override
  MovieModel read(BinaryReader reader) {
    // Kaç adet alan (field) okunacağını belirler
    final numOfFields = reader.readByte();
    // Tüm alanları bir Map'e okur (index -> değer)
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    // Okunan alanlardan MovieModel nesnesi oluşturulur
    return MovieModel(
      id: fields[0] as int,
      title: fields[1] as String,
      posterPath: fields[2] as String,
      overview: fields[3] as String,
      voteAverage: fields[4] as double,
      releaseDate: fields[5] as String,
    );
  }

  /// =========================================================================
  /// write - Hive'a Veri Yazma (Serialization)
  /// =========================================================================
  /// Bir [MovieModel] nesnesini binary formata dönüştürerek Hive
  /// veritabanına yazar. Her alan belirli bir index ile kaydedilir.
  ///
  /// [writer] parametresi: Hive'ın binary yazıcı nesnesi
  /// [obj] parametresi: Yazılacak MovieModel nesnesi
  @override
  void write(BinaryWriter writer, MovieModel obj) {
    // Toplam alan sayısını yaz (6 alan var)
    writer
      ..writeByte(6) // Alan sayısı
      ..writeByte(0) // Field 0: id
      ..write(obj.id)
      ..writeByte(1) // Field 1: title
      ..write(obj.title)
      ..writeByte(2) // Field 2: posterPath
      ..write(obj.posterPath)
      ..writeByte(3) // Field 3: overview
      ..write(obj.overview)
      ..writeByte(4) // Field 4: voteAverage
      ..write(obj.voteAverage)
      ..writeByte(5) // Field 5: releaseDate
      ..write(obj.releaseDate);
  }

  /// hashCode: Adaptör karşılaştırması için typeId tabanlı hash değeri
  @override
  int get hashCode => typeId.hashCode;

  /// operator ==: İki adaptörün aynı olup olmadığını kontrol eder
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
