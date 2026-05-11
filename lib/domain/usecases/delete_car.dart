import '../repositories/car_repository.dart';

class DeleteCar {
  const DeleteCar(this.repository);

  final CarRepository repository;

  Future<void> call(int id) => repository.deleteCar(id);
}
