import 'package:fl_app/src/services/game_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/game/game.dart';
 final gameService = Provider((ref) => GameService());
// final gameDetailProvider = FutureProvider.family<Game?, int>((ref, id) async {
//   final service = ref.read(gameService);
//   final results = await service.getById(id);
//
//   results.fold((err) {
//     print(err);
//     return null;
//   }, (game) =>game);
// });
// final gameService = Provider((ref) => GameService());
final gameDetailProvider = FutureProvider.family<Game?, int>((ref, id) async {
  final service = ref.read(gameService); // Get the GameService instance
  final resultEither = await service.getById(id); // This returns Future<Either<String, Option<Game>>>

  // The fold method needs to return the final value that the FutureProvider
  // should resolve to (Game?), or throw an error.
  return resultEither.fold(
    (err) {
      // If GameService.getById returned a Left (an error string)
      print('Error from GameService.getById caught in provider: $err');
      // Throwing an exception here will make the FutureProvider's state 'error'.
      // This is how you tell FutureProvider that something went wrong.
      throw Exception(err);
    },
    (gameOption) {
      // If GameService.getById returned a Right (an Option<Game>)
      // Now convert Option<Game> to Game? and return it.
      // This returned value will make the FutureProvider's state 'data'.
      print('Game option resolved in provider: $gameOption'); // Debug print
      return gameOption.toNullable(); // Returns Game or null
    },
  );
});