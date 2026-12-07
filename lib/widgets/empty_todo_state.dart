import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/todo_filter.dart';

/// Komponen terpisah saat daftar tugas masih kosong
class EmptyTodoState extends StatelessWidget {
  final TodoFilter filter;

  const EmptyTodoState({
    super.key,
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    String message;
    IconData icon;

    switch (filter) {
      case TodoFilter.all:
        message = 'Belum ada tugas hari ini.\nYuk tulis tugas pertamamu di atas!';
        icon = Icons.assignment_outlined;
        break;
      case TodoFilter.active:
        message = 'Hebat! Semua tugas aktif telah diselesaikan 🎉';
        icon = Icons.task_alt_outlined;
        break;
      case TodoFilter.completed:
        message = 'Belum ada tugas yang selesai.\nSelesaikan tugas dan centang checkbox-nya!';
        icon = Icons.hourglass_empty_rounded;
        break;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.5),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 1.5),
              ),
              child: Icon(
                icon,
                size: 54,
                color: AppColors.primaryLight.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
