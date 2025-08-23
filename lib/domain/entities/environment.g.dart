// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'environment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnvironmentImpl _$$EnvironmentImplFromJson(Map<String, dynamic> json) =>
    _$EnvironmentImpl(
      name: json['name'] as String,
      apiBaseUrl: json['apiBaseUrl'] as String,
      debugMode: json['debugMode'] as bool? ?? false,
      appName: json['appName'] as String,
    );

Map<String, dynamic> _$$EnvironmentImplToJson(_$EnvironmentImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'apiBaseUrl': instance.apiBaseUrl,
      'debugMode': instance.debugMode,
      'appName': instance.appName,
    };
