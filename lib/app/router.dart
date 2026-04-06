import 'package:flutter/material.dart';
import 'package:sudoku/app/app_state.dart';
import 'package:sudoku/core/game_difficulty.dart';
import 'package:sudoku/features/game/presentation/game_page.dart';
import 'package:sudoku/features/home/presentation/home_page.dart';

class AppRouter {
  AppRouter({required AppStateController appState}) : _appState = appState;

  static const String homeRoute = '/';
  static const String gameRoute = '/game';

  final AppStateController _appState;

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case gameRoute:
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: gameRoute),
          builder: (_) => GamePage(
            controller: _appState.currentGameSession,
          ),
        );
      case homeRoute:
      default:
        return MaterialPageRoute<void>(
          settings: const RouteSettings(name: homeRoute),
          builder: (context) => HomePage(
            appState: _appState,
            onStartGame: (difficulty) =>
                _handleStartGame(context, difficulty),
            onContinueGame: () => _handleContinueGame(context),
          ),
        );
    }
  }

  void _handleStartGame(BuildContext context, GameDifficulty difficulty) {
    _appState.startGame(difficulty);
    Navigator.of(context).pushNamed(gameRoute);
  }

  void _handleContinueGame(BuildContext context) {
    if (_appState.currentGameSession == null) {
      return;
    }

    Navigator.of(context).pushNamed(gameRoute);
  }
}
