import '../entities/car.dart';
import '../repositories/car_repository.dart';

class AddCar {
  const AddCar(this.repository);

  final CarRepository repository;

  Future<void> call(Car car) => repository.addCar(car);
}
