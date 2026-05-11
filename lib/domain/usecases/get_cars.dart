import '../entities/car.dart';
import '../repositories/car_repository.dart';

class GetCars {
  const GetCars(this.repository);

  final CarRepository repository;

  Future<List<Car>> call() => repository.getCars();
}
