import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/car.dart';
import '../../domain/usecases/add_car.dart';
import '../../domain/usecases/delete_car.dart';
import '../../domain/usecases/get_cars.dart';
import '../../domain/usecases/update_car.dart';
import 'car_state.dart';

class CarCubit extends Cubit<CarState> {
  CarCubit({
    required this.getCarsUseCase,
    required this.addCarUseCase,
    required this.updateCarUseCase,
    required this.deleteCarUseCase,
  }) : super(const CarInitial());

  final GetCars getCarsUseCase;
  final AddCar addCarUseCase;
  final UpdateCar updateCarUseCase;
  final DeleteCar deleteCarUseCase;

  CarFilterStatus _filter = CarFilterStatus.all;
  CarSortType _sort = CarSortType.newest;

  Future<void> loadCars() async {
    emit(const CarLoading());
    try {
      final cars = await getCarsUseCase();
      emit(_buildLoaded(cars));
    } catch (error) {
      emit(CarError('Gagal memuat data mobil: $error'));
    }
  }

  Future<void> addCar(Car car) async {
    try {
      await addCarUseCase(car);
      await _reloadWithMessage('Mobil berhasil ditambahkan.');
    } catch (error) {
      emit(CarError('Gagal menambah mobil: $error'));
    }
  }

  Future<void> updateCar(Car car) async {
    try {
      await updateCarUseCase(car);
      await _reloadWithMessage('Data mobil berhasil diperbarui.');
    } catch (error) {
      emit(CarError('Gagal memperbarui mobil: $error'));
    }
  }

  Future<void> deleteCar(int id) async {
    try {
      await deleteCarUseCase(id);
      await _reloadWithMessage('Mobil berhasil dihapus.');
    } catch (error) {
      emit(CarError('Gagal menghapus mobil: $error'));
    }
  }

  Future<void> toggleStatus(Car car) async {
    final nextStatus = car.isAvailable ? 'Terjual' : 'Tersedia';
    await updateCar(car.copyWith(status: nextStatus));
  }

  void setFilter(CarFilterStatus filter) {
    _filter = filter;
    final current = state;
    if (current is CarLoaded) {
      emit(_buildLoaded(current.allCars));
    }
  }

  void setSort(CarSortType sort) {
    _sort = sort;
    final current = state;
    if (current is CarLoaded) {
      emit(_buildLoaded(current.allCars));
    }
  }

  Future<void> _reloadWithMessage(String message) async {
    final cars = await getCarsUseCase();
    emit(_buildLoaded(cars, message: message));
  }

  CarLoaded _buildLoaded(List<Car> allCars, {String? message}) {
    final filtered = _applyFilter(allCars);
    final sorted = _applySort(filtered);
    return CarLoaded(
      allCars: allCars,
      cars: sorted,
      filter: _filter,
      sort: _sort,
      message: message,
    );
  }

  List<Car> _applyFilter(List<Car> cars) {
    switch (_filter) {
      case CarFilterStatus.available:
        return cars.where((car) => car.status == 'Tersedia').toList();
      case CarFilterStatus.sold:
        return cars.where((car) => car.status == 'Terjual').toList();
      case CarFilterStatus.all:
        return List<Car>.from(cars);
    }
  }

  List<Car> _applySort(List<Car> cars) {
    final sorted = List<Car>.from(cars);
    switch (_sort) {
      case CarSortType.highestPrice:
        sorted.sort((a, b) => b.harga.compareTo(a.harga));
        break;
      case CarSortType.lowestPrice:
        sorted.sort((a, b) => a.harga.compareTo(b.harga));
        break;
      case CarSortType.priority:
        sorted.sort((a, b) => _priorityRank(b.priority).compareTo(_priorityRank(a.priority)));
        break;
      case CarSortType.deadline:
        sorted.sort((a, b) {
          final aDate = a.dueDate ?? DateTime(9999);
          final bDate = b.dueDate ?? DateTime(9999);
          return aDate.compareTo(bDate);
        });
        break;
      case CarSortType.newest:
        sorted.sort((a, b) => (b.id ?? 0).compareTo(a.id ?? 0));
        break;
    }
    return sorted;
  }

  int _priorityRank(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return 3;
      case 'medium':
        return 2;
      case 'low':
        return 1;
      default:
        return 0;
    }
  }
}
