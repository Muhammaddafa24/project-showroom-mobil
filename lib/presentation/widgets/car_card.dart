import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../domain/entities/car.dart';
import 'car_image.dart';
import 'priority_badge.dart';
import 'status_chip.dart';

class CarCard extends StatelessWidget {
  const CarCard({
    super.key,
    required this.car,
    required this.onTap,
    required this.onDelete,
    required this.onToggleStatus,
  });

  final Car car;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onToggleStatus;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.96, end: 1),
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28),
        child: Container(
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.border.withOpacity(0.88)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.28),
                blurRadius: 28,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Hero(
                    tag: 'car-image-${car.id ?? car.namaMobil}',
                    child: CarImage(imageUrl: car.imageUrl, height: 148, borderRadius: 28),
                  ),
                  Positioned(top: 12, left: 12, child: StatusChip(status: car.status)),
                  Positioned(top: 12, right: 12, child: PriorityBadge(priority: car.priority)),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.namaMobil,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${car.merk} • ${car.tahun}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        CurrencyFormatter.rupiah(car.harga),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.primaryBlue),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Stok ${car.stok} • ${DateFormatter.format(car.dueDate)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 11.5),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Ubah Status',
                            onPressed: onToggleStatus,
                            icon: Icon(
                              car.isAvailable ? Icons.toggle_on_rounded : Icons.toggle_off_rounded,
                              color: car.isAvailable ? AppColors.success : AppColors.textSecondary,
                              size: 30,
                            ),
                          ),
                          IconButton(
                            tooltip: 'Hapus',
                            onPressed: onDelete,
                            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.accentRed),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
