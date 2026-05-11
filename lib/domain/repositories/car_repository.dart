import '../entities/car.dart';

abstract class CarRepository {
  Future<List<Car>> getCars();
  Future<void> addCar(Car car);
  Future<void> updateCar(Car car);
  Future<void> deleteCar(int id);
}
