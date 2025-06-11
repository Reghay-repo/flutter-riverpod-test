import 'package:fl_app/src/models/game/game.dart';
import 'package:fl_app/src/services/game_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GameProvider extends StateNotifier<List<Game>> {
  GameProvider() : super([]) {
    load();
  }

  Future<void> load() async {
    final response = await GameService().list();

    response.fold((err) => print(err), (games) {
      state = games;
    });
  }
}


final gameListProvider = StateNotifierProvider<GameProvider, List<Game>>((ref) {
  return GameProvider();
});
