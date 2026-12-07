import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../viewmodels/todo_viewmodel.dart';
import '../widgets/add_todo_field.dart';
import '../widgets/empty_todo_state.dart';
import '../widgets/todo_counter.dart';
import '../widgets/todo_filter_bar.dart';
import '../widgets/todo_item_tile.dart';

/// Halaman Utama To-Do List
/// Mengintegrasikan widget-widget modular secara clean dan terstruktur.
class TodoHomeScreen extends StatelessWidget {
  const TodoHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TodoViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'My To-Do',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
            color: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppColors.border),
            ),
            onSelected: (value) {
              if (value == 'clear_completed') {
                _confirmClearCompleted(context);
              } else if (value == 'about') {
                _showAboutDialog(context);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'clear_completed',
                child: Row(
                  children: [
                    Icon(Icons.cleaning_services_rounded,
                        color: AppColors.warning, size: 20),
                    SizedBox(width: 10),
                    Text('Bersihkan Yang Selesai'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'about',
                child: Row(
                  children: [
                    Icon(Icons.info_outline_rounded,
                        color: AppColors.textSecondary, size: 20),
                    SizedBox(width: 10),
                    Text('Tentang Aplikasi'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: viewModel.isLoading
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              )
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    // 1. Input Tambah Tugas Baru (Modular Component)
                    const AddTodoField(),

                    const SizedBox(height: 14),

                    // 2. Filter Bar (Semua, Aktif, Selesai) (Modular Component)
                    const TodoFilterBar(),

                    const SizedBox(height: 14),

                    // 3. Counter Tugas & Progress (Modular Component)
                    const TodoCounter(),

                    const SizedBox(height: 12),

                    // 4. Daftar List Tugas
                    Expanded(
                      child: viewModel.filteredTodos.isEmpty
                          ? EmptyTodoState(filter: viewModel.currentFilter)
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              itemCount: viewModel.filteredTodos.length,
                              itemBuilder: (context, index) {
                                final todo = viewModel.filteredTodos[index];
                                return TodoItemTile(
                                  key: ValueKey(todo.id),
                                  todo: todo,
                                  onToggle: () => viewModel.toggleTodo(todo.id),
                                  onDelete: () => _handleDelete(
                                      context, viewModel, todo.id),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  void _handleDelete(
      BuildContext context, TodoViewModel viewModel, String id) async {
    final result = await viewModel.deleteTodo(id);
    if (result == null || !context.mounted) return;

    final (index, item) = result;
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tugas "${item.title}" dihapus'),
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.surface,
        action: SnackBarAction(
          label: 'BATALKAN',
          textColor: AppColors.primary,
          onPressed: () {
            viewModel.restoreTodo(index, item);
          },
        ),
      ),
    );
  }

  void _confirmClearCompleted(BuildContext context) {
    final viewModel = context.read<TodoViewModel>();
    if (viewModel.completedCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tidak ada tugas yang sudah selesai untuk dibersihkan.'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border),
        ),
        title: const Text('Bersihkan Tugas Selesai?'),
        content: Text(
          'Semua tugas yang telah selesai (${viewModel.completedCount} tugas) akan dihapus secara permanen.',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warning,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              viewModel.clearCompleted();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tugas yang selesai telah dibersihkan.'),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Bersihkan'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border),
        ),
        title: const Row(
          children: [
            Icon(Icons.task_alt_rounded, color: AppColors.primary),
            SizedBox(width: 8),
            Text('To-Do List App'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tugas Besar Pemrograman Mobile\nKelompok 1 - To-Do List App',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Fitur Utama:\n'
              '• Tambah tugas baru\n'
              '• Tandai selesai / belum\n'
              '• Filter (semua / aktif / selesai)\n'
              '• Hapus tugas & Undo\n'
              '• Local storage (SharedPreferences)\n'
              '• Counter tugas real-time',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}
