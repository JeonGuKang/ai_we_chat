// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'environment_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EnvironmentDataImpl _$$EnvironmentDataImplFromJson(
  Map<String, dynamic> json,
) => _$EnvironmentDataImpl(
  name: json['name'] as String,
  apiBaseUrl: json['apiBaseUrl'] as String,
  debugMode: json['debugMode'] as bool? ?? false,
  appName: json['appName'] as String,
);

Map<String, dynamic> _$$EnvironmentDataImplToJson(
  _$EnvironmentDataImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'apiBaseUrl': instance.apiBaseUrl,
  'debugMode': instance.debugMode,
  'appName': instance.appName,
};
