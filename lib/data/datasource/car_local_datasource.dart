import 'package:sqflite/sqflite.dart';
import '../models/car_model.dart';
import 'car_database.dart';

abstract class CarLocalDataSource {
  Future<List<CarModel>> getCars();
  Future<int> insertCar(CarModel car);
  Future<int> updateCar(CarModel car);
  Future<int> deleteCar(int id);
}

class CarLocalDataSourceImpl implements CarLocalDataSource {
  CarLocalDataSourceImpl(this.database);

  final CarDatabase database;

  @override
  Future<List<CarModel>> getCars() async {
    final db = await database.database;
    final result = await db.query('cars', orderBy: 'id DESC');
    return result.map(CarModel.fromMap).toList();
  }

  @override
  Future<int> insertCar(CarModel car) async {
    final db = await database.database;
    final data = car.toMap()..remove('id');
    return db.insert('cars', data, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<int> updateCar(CarModel car) async {
    final db = await database.database;
    return db.update(
      'cars',
      car.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [car.id],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<int> deleteCar(int id) async {
    final db = await database.database;
    return db.delete('cars', where: 'id = ?', whereArgs: [id]);
  }
}
