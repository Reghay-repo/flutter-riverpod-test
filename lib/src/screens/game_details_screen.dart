import "package:fl_app/src/components/game_detail.dart";
import "package:fl_app/src/providers/game_detail_provider.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

class GameDetailsScreen extends ConsumerWidget {
  final int gameId;

  const GameDetailsScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(gameDetailProvider(gameId));

    return Scaffold(
      appBar:  AppBar(
        // Use .whenOrNull or a simple if-check for the title
        title: data.whenOrNull(
          data: (game) {
            if (game != null) {
              return Text(game.name);
            }
            return const Text('Game Details'); // Default title if game is null (not found)
          },
          loading: () => const Text('Loading...'), // Title while loading
          // If there's an error, you might still want a default title
          error: (e, st) => const Text('Error'), // Title on error
        ) ?? const Text('Game Details'), // Fallback if .whenOrNull returns null (e.g., initial state)
      ), // Add a title to the AppBar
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
