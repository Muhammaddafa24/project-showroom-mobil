import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/theme/app_theme.dart';
import 'data/datasource/car_database.dart';
import 'data/datasource/car_local_datasource.dart';
import 'data/repository/car_repository_impl.dart';
import 'domain/usecases/add_car.dart';
import 'domain/usecases/delete_car.dart';
import 'domain/usecases/get_cars.dart';
import 'domain/usecases/update_car.dart';
import 'presentation/cubit/car_cubit.dart';
import 'presentation/pages/car_list_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const AutoDriveApp());
}

class AutoDriveApp extends StatelessWidget {
  const AutoDriveApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localDataSource = CarLocalDataSourceImpl(CarDatabase.instance);
    final repository = CarRepositoryImpl(localDataSource);

    return BlocProvider(
      create: (_) => CarCubit(
        getCarsUseCase: GetCars(repository),
        addCarUseCase: AddCar(repository),
        updateCarUseCase: UpdateCar(repository),
        deleteCarUseCase: DeleteCar(repository),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AutoDrive Showroom',
        theme: AppTheme.darkTheme(),
        home: const CarListPage(),
      ),
    );
  }
}