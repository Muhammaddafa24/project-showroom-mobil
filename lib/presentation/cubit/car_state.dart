import 'package:equatable/equatable.dart';
import '../../domain/entities/car.dart';

enum CarFilterStatus { all, available, sold }
enum CarSortType { newest, highestPrice, lowestPrice, priority, deadline }

abstract class CarState extends Equatable {
  const CarState();

  @override
  List<Object?> get props => [];
}

class CarInitial extends CarState {
  const CarInitial();
}

class CarLoading extends CarState {
  const CarLoading();
}

class CarLoaded extends CarState {
  const CarLoaded({
    required this.allCars,
    required this.cars,
    this.filter = CarFilterStatus.all,
    this.sort = CarSortType.newest,
    this.message,
  });

  final List<Car> allCars;
  final List<Car> cars;
  final CarFilterStatus filter;
  final CarSortType sort;
  final String? message;

  CarLoaded copyWith({
    List<Car>? allCars,
    List<Car>? cars,
    CarFilterStatus? filter,
    CarSortType? sort,
    String? message,
    bool clearMessage = false,
  }) {
    return CarLoaded(
      allCars: allCars ?? this.allCars,
      cars: cars ?? this.cars,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [allCars, cars, filter, sort, message];
}

class CarError extends CarState {
  const CarError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
