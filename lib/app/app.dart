import 'package:flutter/material.dart';
import 'package:sudoku/app/app_state.dart';
import 'package:sudoku/app/router.dart';

class SudokuApp extends StatefulWidget {
  const SudokuApp({super.key});

  @override
  State<SudokuApp> createState() => _SudokuAppState();
}

class _SudokuAppState extends State<SudokuApp> {
  late final AppStateController _appStateController;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appStateController = AppStateController();
    _appRouter = AppRouter(appState: _appStateController);
  }

  @override
  void dispose() {
    _appStateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sudoku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D63A8)),
        useMaterial3: true,
      ),
      initialRoute: AppRouter.homeRoute,
      onGenerateRoute: _appRouter.onGenerateRoute,
    );
  }
}
