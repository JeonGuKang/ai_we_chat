// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppStateImpl _$$AppStateImplFromJson(Map<String, dynamic> json) =>
    _$AppStateImpl(
      isLoading: json['isLoading'] as bool? ?? false,
      currentTheme:
          $enumDecodeNullable(_$AppThemeEnumMap, json['currentTheme']) ??
          AppTheme.light,
      language: json['language'] as String? ?? 'ko',
    );

Map<String, dynamic> _$$AppStateImplToJson(_$AppStateImpl instance) =>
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
