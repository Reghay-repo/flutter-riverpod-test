import 'package:fl_app/src/providers/game_detail_provider.dart';
import 'package:fl_app/src/providers/game_provider.dart';
import 'package:fl_app/src/services/game_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import '../models/game/game.dart';

class GameFormProvider extends StateNotifier<Game> {
  final Ref ref;

  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController consoleController = TextEditingController();
  final TextEditingController releaseYearController = TextEditingController();

  GameFormProvider(this.ref, Game initialState) : super(initialState) {
    updateControllers();

    //   add listeners
    nameController.addListener(() {
      state = state.copyWith(name: nameController.text);
    });

    consoleController.addListener(() {
      state = state.copyWith(console: consoleController.text);
    });

    releaseYearController.addListener(() {
      state = state.copyWith(
        releaseYear: int.tryParse(releaseYearController.text) ?? 0,
      );
    });
  }

  load(Game game) {
    // get state
    state = game;
    // then update it in the form
    updateControllers();
  }

  clear() {
    state = Game.empty();
    updateControllers();
  }

  updateControllers() {
    nameController.text = state.name;
    consoleController.text = state.console!;
    releaseYearController.text =
        state.releaseYear == 0 ? '' : state.releaseYear.toString();
  }

  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Name should not be empty";
    }

    return null;
  }

  String? consoleValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Console should not be empty";
    }

    return null;
  }

  String? releaseYearValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Year should not be empty";
    }

    final intValue = int.tryParse(value);

    if (intValue == null || intValue < 1985) {
      return "Invalid year";
    }
    return null;
  }

  Future<Either<String?, Game>> submit() async {
    if (!formKey!.currentState!.validate()) {
      return left(null);
    }

    final results = await GameService().save(state);

    print('results');
    print(results);
    return results.fold((e) => left(e), (game) {
      clear();
      ref.invalidate(gameListProvider);
      ref.invalidate(gameDetailProvider(game.id));
      return right(game);
    });
  }
}

final gameFormProvider = StateNotifierProvider<GameFormProvider, Game>((ref) {
  return GameFormProvider(ref, Game.empty());
});
