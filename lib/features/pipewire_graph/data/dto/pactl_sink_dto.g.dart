// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pactl_sink_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PactlSinkDto _$PactlSinkDtoFromJson(Map<String, dynamic> json) =>
    _PactlSinkDto(
      name: json['name'] as String,
      description: json['description'] as String?,
      properties:
          json['properties'] as Map<String, dynamic>? ??
          const <String, dynamic>{},
    );

Map<String, dynamic> _$PactlSinkDtoToJson(_PactlSinkDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'properties': instance.properties,
    };
