import 'dart:convert';

import 'package:fl_app/src/models/game/game.dart';
import 'package:fl_app/src/services/base_service.dart';
import 'package:fpdart/fpdart.dart';

class GameService extends BaseService {
  static const gamePath = "/games";

  Future<Either<String, List<Game>>> list() async {
    final response = await get(path: gamePath);
    return response!.fold(
      (err) => left(err),
      (response) => right(
        response['data'].map<Game>((json) => Game.fromJson(json)).toList(),
      ),
    );
  }

  Future<Either<String, Option<Game>>> getById(int id) async {
    final response = await get(path: '$gamePath?id=eq.$id');
      print('Response from BaseService.get: $response'); // Debug print

    // Handle potential null response from BaseService.get (if it can return null)
    if (response == null) {
      return left('Network request failed or returned null response.');
    }
    return response!.fold(
      (err) {
        // If BaseService.get returned an error (left side)
        print('Error from BaseService: $err');
        return left(err);
      },
      (dataMap) {
        // If BaseService.get returned success (right side)
        // dataMap here is the Map<String, dynamic> returned by BaseService.get's success path
        // which was { 'data': actual_api_response }.
        // The actual_api_response, as per your error, is a List<dynamic>.

        final dynamic apiResponseData = dataMap['data']; // This is the List<dynamic>

        if (apiResponseData is! List) {
          // This should ideally not happen if the API consistently returns a list.
          // But it's a good defensive check.
          print('API response for ID $id was not a List: $apiResponseData');
          return left('Unexpected API response format for game ID $id.');
        }

        final List<dynamic> gameList = apiResponseData;

        if (gameList.isEmpty) {
          print('Game with ID $id not found in response list.');
          return  right(none()); // Return null if no game found
        } else {
          // Assuming the first item in the list is the game we want
          final Map<String, dynamic> gameJson = gameList[0] as Map<String, dynamic>;
          print('Found game JSON: $gameJson');
          return right(some(Game.fromJson(gameJson)));
        }
      },
    );
  }

Future<Either<String, Game>> save(int id, Game game) async {
  return (id <= 0) ? _create(game) : _update(id, game);
}

  Future<Either<String, Game>> _update(int id, Game game) async {
    final response = await patch(
      path: '$gamePath?id=eq.$id',
      data: game.toJson(),
    );
    return response!.fold(
      (err) => left(err),
      (response) => right(Game.fromJson(response['data'])),
    );
  }

  Future<Either<String, Game>> _create(Game game) async {
    final response = await post(path: gamePath, data: game.toJson());
    return response!.fold(
      (err) => left(err),
      (response) => right(Game.fromJson(response['data'])),
    );
  }

  Future<Either<String, bool>> remove(int id) async {
    final response = await delete(path: '$gamePath?id=eq.$id');
    return response!.fold((err) => left(err), (response) => right(true));
  }
}
