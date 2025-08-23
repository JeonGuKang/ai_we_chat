// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_state_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppStateDataImpl _$$AppStateDataImplFromJson(Map<String, dynamic> json) =>
    _$AppStateDataImpl(
      isLoading: json['isLoading'] as bool? ?? false,
      currentTheme:
          $enumDecodeNullable(_$AppThemeEnumMap, json['currentTheme']) ??
          AppTheme.light,
      language: json['language'] as String? ?? 'ko',
    );

Map<String, dynamic> _$$AppStateDataImplToJson(_$AppStateDataImpl instance) =>
    <String, dynamic>{
      'isLoading': instance.isLoading,
      'currentTheme': _$AppThemeEnumMap[instance.currentTheme]!,
      'language': instance.language,
    };

const _$AppThemeEnumMap = {
  AppTheme.light: 'light',
  AppTheme.dark: 'dark',
  AppTheme.system: 'system',
};
