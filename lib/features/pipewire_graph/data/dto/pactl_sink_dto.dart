import 'package:freezed_annotation/freezed_annotation.dart';

part 'pactl_sink_dto.freezed.dart';
part 'pactl_sink_dto.g.dart';

/// One sink of `pactl --format=json list sinks`.
@freezed
abstract class PactlSinkDto with _$PactlSinkDto {
  const factory PactlSinkDto({
    /// `node.name` of the sink.
    required String name,

    /// pactl prints `(null)` when the description is not plain ASCII.
    String? description,

    /// Node properties, all as strings.
    @Default(<String, dynamic>{}) Map<String, dynamic> properties,
  }) = _PactlSinkDto;

  factory PactlSinkDto.fromJson(Map<String, Object?> json) => _$PactlSinkDtoFromJson(json);
}
