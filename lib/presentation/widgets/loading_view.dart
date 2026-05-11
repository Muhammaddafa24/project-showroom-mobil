import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 52,
            height: 52,
            child: CircularProgressIndicator(strokeWidth: 3, color: AppColors.primaryBlue),
          ),
          SizedBox(height: 18),
          Text('Memuat showroom...', style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
