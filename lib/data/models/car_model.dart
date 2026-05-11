import '../../domain/entities/car.dart';

class CarModel extends Car {
  const CarModel({
    super.id,
    required super.namaMobil,
    required super.merk,
    required super.harga,
    required super.deskripsi,
    required super.tahun,
    required super.warna,
    required super.stok,
    required super.status,
    required super.priority,
    required super.dueDate,
    required super.imageUrl,
  });

  factory CarModel.fromEntity(Car car) {
    return CarModel(
      id: car.id,
      namaMobil: car.namaMobil,
      merk: car.merk,
      harga: car.harga,
      deskripsi: car.deskripsi,
      tahun: car.tahun,
      warna: car.warna,
      stok: car.stok,
      status: car.status,
      priority: car.priority,
      dueDate: car.dueDate,
      imageUrl: car.imageUrl,
    );
  }

  factory CarModel.fromMap(Map<String, dynamic> map) {
    return CarModel(
      id: map['id'] as int?,
      namaMobil: map['namaMobil'] as String? ?? '',
      merk: map['merk'] as String? ?? '',
      harga: (map['harga'] as num?)?.toDouble() ?? 0,
      deskripsi: map['deskripsi'] as String? ?? '',
      tahun: (map['tahun'] as num?)?.toInt() ?? DateTime.now().year,
      warna: map['warna'] as String? ?? '',
      stok: (map['stok'] as num?)?.toInt() ?? 0,
      status: map['status'] as String? ?? 'Tersedia',
      priority: map['priority'] as String? ?? 'Medium',
      dueDate: map['dueDate'] == null || (map['dueDate'] as String).isEmpty
          ? null
          : DateTime.tryParse(map['dueDate'] as String),
      imageUrl: map['imageUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'namaMobil': namaMobil,
      'merk': merk,
      'harga': harga,
      'deskripsi': deskripsi,
      'tahun': tahun,
      'warna': warna,
      'stok': stok,
      'status': status,
      'priority': priority,
      'dueDate': dueDate?.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }
}
