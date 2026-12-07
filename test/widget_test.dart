import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todolist_app/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App renders My To-Do header and Add Todo field',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());
    await tester.pumpAndSettle();

    // Check AppBar title
    expect(find.text('My To-Do'), findsOneWidget);

    // Check filter buttons
    expect(find.text('Semua'), findsOneWidget);
    expect(find.text('Aktif'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);

    // Check hint text
    expect(find.text('Tambah tugas baru...'), findsOneWidget);
  });
}
