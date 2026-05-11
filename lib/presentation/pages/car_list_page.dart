import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../domain/entities/car.dart';
import '../cubit/car_cubit.dart';
import '../cubit/car_state.dart';
import '../widgets/car_card.dart';
import '../widgets/confirm_delete_dialog.dart';
import '../widgets/empty_state.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import 'car_detail_page.dart';
import 'car_form_page.dart';

class CarListPage extends StatefulWidget {
  const CarListPage({super.key});

  @override
  State<CarListPage> createState() => _CarListPageState();
}

class _CarListPageState extends State<CarListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    context.read<CarCubit>().loadCars();
    _searchController.addListener(() => setState(() => _query = _searchController.text.trim().toLowerCase()));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddForm,
        backgroundColor: AppColors.primaryBlue,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah Mobil', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: BlocConsumer<CarCubit, CarState>(
        listener: (context, state) {
          if (state is CarLoaded && state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message!)));
          }
          if (state is CarError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return CustomScrollView(
            slivers: [
              _PremiumAppBar(searchController: _searchController),
              if (state is CarLoading || state is CarInitial)
                const SliverFillRemaining(child: LoadingView())
              else if (state is CarError)
                SliverFillRemaining(child: ErrorView(message: state.message, onRetry: () => context.read<CarCubit>().loadCars()))
              else if (state is CarLoaded) ...[
                SliverToBoxAdapter(child: _Toolbar(state: state)),
                _CarContent(
                  cars: _searchedCars(state.cars),
                  hasOriginalData: state.allCars.isNotEmpty,
                  onAdd: _openAddForm,
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  List<Car> _searchedCars(List<Car> cars) {
    if (_query.isEmpty) return cars;
    return cars.where((car) {
      final target = '${car.namaMobil} ${car.merk} ${car.status} ${car.warna} ${car.tahun}'.toLowerCase();
      return target.contains(_query);
    }).toList();
  }

  void _openAddForm() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const CarFormPage()));
  }
}

class _PremiumAppBar extends StatelessWidget {
  const _PremiumAppBar({required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 230,
      collapsedHeight: 86,
      flexibleSpace: Container(
        decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(Icons.directions_car_filled_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AutoDrive Showroom',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white),
                          ),
                          SizedBox(height: 2),
                          Text('Premium car marketplace manager', style: TextStyle(color: Colors.white70, fontSize: 12.5)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari nama, merk, warna, status...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: IconButton(
                      onPressed: searchController.clear,
                      icon: const Icon(Icons.close_rounded),
                    ),
                    fillColor: Colors.black.withOpacity(0.24),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: BorderSide(color: Colors.white.withOpacity(0.16)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: const BorderSide(color: Colors.white, width: 1.2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.state});

  final CarLoaded state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${state.cars.length} Mobil',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                ),
              ),
              _SortMenu(current: state.sort),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _FilterChip(label: 'Semua', value: CarFilterStatus.all, current: state.filter),
                _FilterChip(label: 'Tersedia', value: CarFilterStatus.available, current: state.filter),
                _FilterChip(label: 'Terjual', value: CarFilterStatus.sold, current: state.filter),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.value, required this.current});

  final String label;
  final CarFilterStatus value;
  final CarFilterStatus current;

  @override
  Widget build(BuildContext context) {
    final selected = value == current;
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        selected: selected,
        label: Text(label),
        onSelected: (_) => context.read<CarCubit>().setFilter(value),
        selectedColor: AppColors.primaryBlue,
        labelStyle: TextStyle(color: selected ? Colors.white : AppColors.textSecondary, fontWeight: FontWeight.w800),
        backgroundColor: AppColors.surface,
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    );
  }
}

class _SortMenu extends StatelessWidget {
  const _SortMenu({required this.current});

  final CarSortType current;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<CarSortType>(
      initialValue: current,
      onSelected: (value) => context.read<CarCubit>().setSort(value),
      color: AppColors.surfaceLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      itemBuilder: (context) => const [
        PopupMenuItem(value: CarSortType.newest, child: Text('Terbaru')),
        PopupMenuItem(value: CarSortType.highestPrice, child: Text('Harga tertinggi')),
        PopupMenuItem(value: CarSortType.lowestPrice, child: Text('Harga terendah')),
        PopupMenuItem(value: CarSortType.priority, child: Text('Prioritas')),
        PopupMenuItem(value: CarSortType.deadline, child: Text('Deadline')),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sort_rounded, size: 20),
            SizedBox(width: 8),
            Text('Sort', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}

class _CarContent extends StatelessWidget {
  const _CarContent({required this.cars, required this.hasOriginalData, required this.onAdd});

  final List<Car> cars;
  final bool hasOriginalData;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    if (cars.isEmpty) {
      return SliverFillRemaining(
        child: hasOriginalData
            ? const Center(
                child: Text('Tidak ada mobil yang cocok dengan filter/search.', style: TextStyle(color: AppColors.textSecondary)),
              )
            : EmptyState(onAdd: onAdd),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 110),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          final crossAxisCount = width >= 980 ? 4 : width >= 680 ? 3 : 2;
          return SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 18,
              crossAxisSpacing: 18,
              childAspectRatio: width < 390 ? 0.62 : 0.68,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final car = cars[index];
                return CarCard(
                  car: car,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CarDetailPage(car: car))),
                  onDelete: () => _delete(context, car),
                  onToggleStatus: () => context.read<CarCubit>().toggleStatus(car),
                );
              },
              childCount: cars.length,
            ),
          );
        },
      ),
    );
  }

  Future<void> _delete(BuildContext context, Car car) async {
    final confirmed = await ConfirmDeleteDialog.show(context, car.namaMobil);
    if (!confirmed || !context.mounted || car.id == null) return;
    await context.read<CarCubit>().deleteCar(car.id!);
  }
}
