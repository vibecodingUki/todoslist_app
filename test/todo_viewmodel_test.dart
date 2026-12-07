import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist_app/models/todo_filter.dart';
import 'package:todolist_app/services/storage_service.dart';
import 'package:todolist_app/viewmodels/todo_viewmodel.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('TodoViewModel Requirements Test', () {
    test('1. Tambah tugas baru & 6. Counter tugas bertambah', () async {
      final vm = TodoViewModel(
        storageService: StorageService(),
        autoLoad: false,
      );
      await vm.loadTodos();

      expect(vm.totalCount, 0);
      expect(vm.activeCount, 0);

      // Tambah tugas pertama
      await vm.addTodo('Belajar Flutter');
      expect(vm.totalCount, 1);
      expect(vm.activeCount, 1);
      expect(vm.filteredTodos.first.title, 'Belajar Flutter');
      expect(vm.filteredTodos.first.isCompleted, false);

      // Tambah tugas kedua
      await vm.addTodo('Setup project');
      expect(vm.totalCount, 2);
      expect(vm.activeCount, 2);
    });

    test('2. Tandai selesai / belum (Toggle completion)', () async {
      final vm = TodoViewModel(
        storageService: StorageService(),
        autoLoad: false,
      );
      await vm.loadTodos();

      await vm.addTodo('Tugas 1');
      final id = vm.allTodos.first.id;

      // Tandai selesai
      await vm.toggleTodo(id);
      expect(vm.allTodos.first.isCompleted, true);
      expect(vm.activeCount, 0);
      expect(vm.completedCount, 1);

      // Tandai belum selesai
      await vm.toggleTodo(id);
      expect(vm.allTodos.first.isCompleted, false);
      expect(vm.activeCount, 1);
      expect(vm.completedCount, 0);
    });

    test('3. Filter (Semua / Aktif / Selesai)', () async {
      final vm = TodoViewModel(
        storageService: StorageService(),
        autoLoad: false,
      );
      await vm.loadTodos();

      await vm.addTodo('Tugas Aktif 1');
      await vm.addTodo('Tugas Aktif 2');
      await vm.addTodo('Tugas Selesai');

      // Selesaikan satu tugas
      final selesaiId = vm.allTodos.first.id;
      await vm.toggleTodo(selesaiId);

      // Filter: Semua
      vm.setFilter(TodoFilter.all);
      expect(vm.filteredTodos.length, 3);

      // Filter: Aktif
      vm.setFilter(TodoFilter.active);
      expect(vm.filteredTodos.length, 2);
      for (final item in vm.filteredTodos) {
        expect(item.isCompleted, false);
      }

      // Filter: Selesai
      vm.setFilter(TodoFilter.completed);
      expect(vm.filteredTodos.length, 1);
      expect(vm.filteredTodos.first.isCompleted, true);
    });

    test('4. Hapus tugas & Restore (Undo)', () async {
      final vm = TodoViewModel(
        storageService: StorageService(),
        autoLoad: false,
      );
      await vm.loadTodos();

      await vm.addTodo('Tugas untuk dihapus');
      final id = vm.allTodos.first.id;

      final result = await vm.deleteTodo(id);
      expect(result, isNotNull);
      expect(vm.totalCount, 0);

      // Restore / Undo
      final (index, item) = result!;
      await vm.restoreTodo(index, item);
      expect(vm.totalCount, 1);
      expect(vm.allTodos.first.title, 'Tugas untuk dihapus');
    });

    test('5. Simpan ke local storage (Persistensi SharedPreferences)', () async {
      final storage = StorageService();
      final vm1 = TodoViewModel(storageService: storage, autoLoad: false);
      await vm1.loadTodos();

      await vm1.addTodo('Data Tersimpan');

      // Inisialisasi ViewModel baru seolah-olah aplikasi dibuka ulang
      final vm2 = TodoViewModel(storageService: storage, autoLoad: false);
      await vm2.loadTodos();

      expect(vm2.totalCount, 1);
      expect(vm2.allTodos.first.title, 'Data Tersimpan');
    });
  });
}
