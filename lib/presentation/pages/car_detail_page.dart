import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/car.dart';
import '../cubit/car_cubit.dart';
import '../widgets/car_image.dart';
import '../widgets/confirm_delete_dialog.dart';
import '../widgets/priority_badge.dart';
import '../widgets/status_chip.dart';
import 'car_form_page.dart';

class CarDetailPage extends StatelessWidget {
  const CarDetailPage({super.key, required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            actions: [
              IconButton(
                tooltip: 'Edit',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CarFormPage(car: car)),
                ),
                icon: const Icon(Icons.edit_rounded),
              ),
              IconButton(
                tooltip: 'Hapus',
                onPressed: () => _delete(context),
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'car-image-${car.id ?? car.namaMobil}',
                    child: CarImage(imageUrl: car.imageUrl, height: 330, borderRadius: 0),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, AppColors.background.withOpacity(0.95)],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            StatusChip(status: car.status),
                            const SizedBox(width: 10),
                            PriorityBadge(priority: car.priority),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          car.namaMobil,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${car.merk} • ${car.tahun} • ${car.warna}',
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PricePanel(car: car),
                  const SizedBox(height: 18),
                  _InfoGrid(car: car),
                  const SizedBox(height: 20),
                  const Text('Deskripsi', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  Text(car.deskripsi, style: const TextStyle(color: AppColors.textSecondary, height: 1.55)),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          decoration: BoxDecoration(
            color: AppColors.background.withOpacity(0.92),
            border: const Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CarFormPage(car: car)),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(color: AppColors.primaryBlue),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  icon: const Icon(Icons.edit_rounded),
                  label: const Text('Edit'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _delete(context),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentRed),
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: const Text('Delete'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _delete(BuildContext context) async {
    final confirmed = await ConfirmDeleteDialog.show(context, car.namaMobil);
    if (!confirmed || !context.mounted || car.id == null) return;
    await context.read<CarCubit>().deleteCar(car.id!);
    if (context.mounted) Navigator.pop(context);
  }
}

class _PricePanel extends StatelessWidget {
  const _PricePanel({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Harga Showroom', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text(
            CurrencyFormatter.rupiah(car.harga),
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.primaryBlue),
          ),
        ],
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final items = [
      _InfoItem('Merk', car.merk, Icons.workspace_premium_rounded),
      _InfoItem('Tahun', car.tahun.toString(), Icons.calendar_month_rounded),
      _InfoItem('Warna', car.warna, Icons.palette_rounded),
      _InfoItem('Stok', car.stok.toString(), Icons.inventory_2_rounded),
      _InfoItem('Priority', car.priority, Icons.flag_rounded),
      _InfoItem('Deadline', DateFormatter.format(car.dueDate), Icons.event_available_rounded),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 680 ? 3 : 2;
        return GridView.builder(
          itemCount: items.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.72,
          ),
          itemBuilder: (context, index) => _InfoCard(item: items[index]),
        );
      },
    );
  }
}

class _InfoItem {
  const _InfoItem(this.title, this.value, this.icon);

  final String title;
  final String value;
  final IconData icon;
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.item});

  final _InfoItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, color: AppColors.primaryBlue),
          const SizedBox(height: 10),
          Text(item.title, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            item.value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
