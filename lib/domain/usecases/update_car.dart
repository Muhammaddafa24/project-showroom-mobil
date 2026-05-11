import '../entities/car.dart';
import '../repositories/car_repository.dart';

class UpdateCar {
  const UpdateCar(this.repository);

  final CarRepository repository;

  Future<void> call(Car car) => repository.updateCar(car);
}
