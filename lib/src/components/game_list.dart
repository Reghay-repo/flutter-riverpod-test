import "package:fl_app/src/components/game_list_tile.dart";
import "package:fl_app/src/providers/game_provider.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../screens/game_details_screen.dart";

class GameList extends ConsumerWidget {
  const GameList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = ref.watch(gameListProvider);

    // if (games.isEmpty) {
    //   return const Center(
    //     child: CircularProgressIndicator(),
    //   ); // or empty message
    // }

    return ListView.builder(
      itemCount: games.length,
      itemBuilder: (ctx, index) {
        final game = games[index];
        return GameListTile(
          game: game,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) {
                  return GameDetailsScreen(gameId: game.id);
                },
              ),
            );
          },
        );
      },
    );
  }
}
