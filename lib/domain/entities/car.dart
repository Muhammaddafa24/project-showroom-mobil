import 'package:equatable/equatable.dart';

class Car extends Equatable {
  const Car({
    this.id,
    required this.namaMobil,
    required this.merk,
    required this.harga,
    required this.deskripsi,
    required this.tahun,
    required this.warna,
    required this.stok,
    required this.status,
    required this.priority,
    required this.dueDate,
    required this.imageUrl,
  });

  final int? id;
  final String namaMobil;
  final String merk;
  final double harga;
  final String deskripsi;
  final int tahun;
  final String warna;
  final int stok;
  final String status;
  final String priority;
  final DateTime? dueDate;
  final String imageUrl;

  bool get isAvailable => status.toLowerCase() == 'tersedia';

  Car copyWith({
    int? id,
    String? namaMobil,
    String? merk,
    double? harga,
    String? deskripsi,
    int? tahun,
    String? warna,
    int? stok,
    String? status,
    String? priority,
    DateTime? dueDate,
    String? imageUrl,
    bool clearDueDate = false,
  }) {
    return Car(
      id: id ?? this.id,
      namaMobil: namaMobil ?? this.namaMobil,
      merk: merk ?? this.merk,
      harga: harga ?? this.harga,
      deskripsi: deskripsi ?? this.deskripsi,
      tahun: tahun ?? this.tahun,
      warna: warna ?? this.warna,
      stok: stok ?? this.stok,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      dueDate: clearDueDate ? null : dueDate ?? this.dueDate,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  List<Object?> get props => [
        id,
        namaMobil,
        merk,
        harga,
        deskripsi,
        tahun,
        warna,
        stok,
        status,
        priority,
        dueDate,
        imageUrl,
      ];
}
