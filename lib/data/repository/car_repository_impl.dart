import '../../domain/entities/car.dart';
import '../../domain/repositories/car_repository.dart';
import '../datasource/car_local_datasource.dart';
import '../models/car_model.dart';

class CarRepositoryImpl implements CarRepository {
  CarRepositoryImpl(this.localDataSource);

  final CarLocalDataSource localDataSource;

  @override
  Future<List<Car>> getCars() => localDataSource.getCars();

  @override
  Future<void> addCar(Car car) async {
    await localDataSource.insertCar(CarModel.fromEntity(car));
  }

  @override
  Future<void> updateCar(Car car) async {
    if (car.id == null) {
      throw Exception('ID mobil tidak ditemukan.');
    }
    await localDataSource.updateCar(CarModel.fromEntity(car));
  }

  @override
  Future<void> deleteCar(int id) async {
    await localDataSource.deleteCar(id);
  }
}
