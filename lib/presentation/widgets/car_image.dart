import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CarImage extends StatelessWidget {
  const CarImage({
    super.key,
    required this.imageUrl,
    this.height = 180,
    this.width,
    this.borderRadius = 24,
  });

  final String imageUrl;
  final double height;
  final double? width;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl.trim().isNotEmpty;
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: width ?? double.infinity,
        child: hasImage
            ? Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const _FallbackCarImage(),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const _FallbackCarImage(isLoading: true);
                },
              )
            : const _FallbackCarImage(),
      ),
    );
  }
}

class _FallbackCarImage extends StatelessWidget {
  const _FallbackCarImage({this.isLoading = false});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.premiumGradient),
      child: Center(
        child: isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Icon(Icons.directions_car_filled_rounded, color: Colors.white, size: 52),
      ),
    );
  }
}
