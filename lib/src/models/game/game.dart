import 'package:freezed_annotation/freezed_annotation.dart';
// import 'package:json_annotation/json_annotation.dart'; // Keep commented if not explicitly needed elsewhere

part 'game.freezed.dart';

part 'game.g.dart';

@freezed
abstract class Game with _$Game {
  const Game._();

  const factory Game({
    // --- Change type here ---
    @JsonKey(includeToJson: false) required int id,
    // --- End Change ---
    required String name,
    required String? console,
    required String photo,
    @JsonKey(name: 'release_year')
    required int? releaseYear,
    @JsonKey(name: 'created_at', includeToJson: false)
    required DateTime createdAt,
  }) = _Game;

  factory Game.fromJson(Map<String, dynamic> json) => _$GameFromJson(json);

  factory Game.empty() {
    return Game(
      id: 0,
      name: '',
      console: '',
      photo: '',
      releaseYear: 0,
      createdAt: DateTime.now(),
    );
  }

  void method() {
    print('hello world');
  }
}
