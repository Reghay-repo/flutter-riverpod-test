import "package:fl_app/src/components/game_detail.dart";
import "package:fl_app/src/providers/game_detail_provider.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../providers/game_form_provider.dart";
import "game_form_screen.dart";

class GameDetailsScreen extends ConsumerWidget {
  final int gameId;

  const GameDetailsScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(gameDetailProvider(gameId));

    return Scaffold(
      appBar: data.whenOrNull(
        data:
            (game) => AppBar(
              title: Text(game!.name ?? 'Game Details'),
              actions: [

                  TextButton(
                    onPressed: () {
                      // Pre-load the form provider with the current game's data
                      ref.read(gameFormProvider.notifier).load(game);

                      // Navigate to the form screen for editing
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const GameFormScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'EDIT',
                      style: TextStyle(
                        // TextButtons on an AppBar usually need an explicit color to be visible

                      ),
                    ),
                  ),
              ],
            ),
        error: (e,_) => AppBar(title: Text("Error Occurred"),),
        loading:()=> AppBar()
      ),

      body: data.when(
        data: (game) {
          debugPrint('Game data received in UI: $game');
          if (game == null) {
            debugPrint('Game is null, showing "Game not found"');
            return Center(child: Text('Game not found'));
          } else {
            debugPrint('Game is NOT null. Game name: ${game.name}');
            return GameDetail(game: game);
          }
        },
        error: (e, st) {
          debugPrint('Error state in UI: $e');
          return Center(
            child: Text(
              'Error: ${e.toString()}',
              style: TextStyle(color: Colors.red),
            ),
          );
        },
        loading: () {
          debugPrint('Loading state in UI');
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
