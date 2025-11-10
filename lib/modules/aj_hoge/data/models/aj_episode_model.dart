import 'package:json_annotation/json_annotation.dart';
import 'package:audingo/modules/aj_hoge/domain/entities/aj_episode.dart';

part 'aj_episode_model.g.dart';

/// Data Transfer Object for AJ Episode from Supabase
@JsonSerializable()
class AjEpisodeModel {
  final String id;
  final String title;
  final String? image;
  @JsonKey(name: 'level_tag')
  final String? levelTag;

  AjEpisodeModel({
    required this.id,
    required this.title,
    this.image,
    this.levelTag,
  });

  factory AjEpisodeModel.fromJson(Map<String, dynamic> json) =>
      _$AjEpisodeModelFromJson(json);

  Map<String, dynamic> toJson() => _$AjEpisodeModelToJson(this);

  /// Convert DTO to domain entity
  AjEpisode toDomain() {
    return AjEpisode(
      id: id,
      title: title,
      image: image,
      levelTag: levelTag,
    );
  }
}
