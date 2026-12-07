import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'constants/app_theme.dart';
import 'screens/todo_home_screen.dart';
import 'services/storage_service.dart';
import 'viewmodels/todo_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TodoViewModel(storageService: StorageService()),
        ),
      ],
      child: MaterialApp(
        title: 'To-Do List App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const TodoHomeScreen(),
      ),
    );
  }
}
