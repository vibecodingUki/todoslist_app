enum TodoFilter {
  all,
  active,
  completed,
}

extension TodoFilterExtension on TodoFilter {
  String get label {
    switch (this) {
      case TodoFilter.all:
        return 'Semua';
      case TodoFilter.active:
        return 'Aktif';
      case TodoFilter.completed:
        return 'Selesai';
    }
  }
}
