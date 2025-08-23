// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'environment_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EnvironmentData _$EnvironmentDataFromJson(Map<String, dynamic> json) {
  return _EnvironmentData.fromJson(json);
}

/// @nodoc
mixin _$EnvironmentData {
  String get name => throw _privateConstructorUsedError;
  String get apiBaseUrl => throw _privateConstructorUsedError;
  bool get debugMode => throw _privateConstructorUsedError;
  String get appName => throw _privateConstructorUsedError;

  /// Serializes this EnvironmentData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EnvironmentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EnvironmentDataCopyWith<EnvironmentData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnvironmentDataCopyWith<$Res> {
  factory $EnvironmentDataCopyWith(
    EnvironmentData value,
    $Res Function(EnvironmentData) then,
  ) = _$EnvironmentDataCopyWithImpl<$Res, EnvironmentData>;
  @useResult
  $Res call({String name, String apiBaseUrl, bool debugMode, String appName});
}

/// @nodoc
class _$EnvironmentDataCopyWithImpl<$Res, $Val extends EnvironmentData>
    implements $EnvironmentDataCopyWith<$Res> {
  _$EnvironmentDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EnvironmentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? apiBaseUrl = null,
    Object? debugMode = null,
    Object? appName = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            apiBaseUrl: null == apiBaseUrl
                ? _value.apiBaseUrl
                : apiBaseUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            debugMode: null == debugMode
                ? _value.debugMode
                : debugMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            appName: null == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EnvironmentDataImplCopyWith<$Res>
    implements $EnvironmentDataCopyWith<$Res> {
  factory _$$EnvironmentDataImplCopyWith(
    _$EnvironmentDataImpl value,
    $Res Function(_$EnvironmentDataImpl) then,
  ) = __$$EnvironmentDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String apiBaseUrl, bool debugMode, String appName});
}

/// @nodoc
class __$$EnvironmentDataImplCopyWithImpl<$Res>
    extends _$EnvironmentDataCopyWithImpl<$Res, _$EnvironmentDataImpl>
    implements _$$EnvironmentDataImplCopyWith<$Res> {
  __$$EnvironmentDataImplCopyWithImpl(
    _$EnvironmentDataImpl _value,
    $Res Function(_$EnvironmentDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EnvironmentData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? apiBaseUrl = null,
    Object? debugMode = null,
    Object? appName = null,
  }) {
    return _then(
      _$EnvironmentDataImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        apiBaseUrl: null == apiBaseUrl
            ? _value.apiBaseUrl
            : apiBaseUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        debugMode: null == debugMode
            ? _value.debugMode
            : debugMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        appName: null == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EnvironmentDataImpl implements _EnvironmentData {
  const _$EnvironmentDataImpl({
    required this.name,
    required this.apiBaseUrl,
    this.debugMode = false,
    required this.appName,
  });

  factory _$EnvironmentDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnvironmentDataImplFromJson(json);

  @override
  final String name;
  @override
  final String apiBaseUrl;
  @override
  @JsonKey()
  final bool debugMode;
  @override
  final String appName;

  @override
  String toString() {
    return 'EnvironmentData(name: $name, apiBaseUrl: $apiBaseUrl, debugMode: $debugMode, appName: $appName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnvironmentDataImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.apiBaseUrl, apiBaseUrl) ||
                other.apiBaseUrl == apiBaseUrl) &&
            (identical(other.debugMode, debugMode) ||
                other.debugMode == debugMode) &&
            (identical(other.appName, appName) || other.appName == appName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, apiBaseUrl, debugMode, appName);

  /// Create a copy of EnvironmentData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EnvironmentDataImplCopyWith<_$EnvironmentDataImpl> get copyWith =>
      __$$EnvironmentDataImplCopyWithImpl<_$EnvironmentDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EnvironmentDataImplToJson(this);
  }
}

abstract class _EnvironmentData implements EnvironmentData {
  const factory _EnvironmentData({
    required final String name,
    required final String apiBaseUrl,
    final bool debugMode,
    required final String appName,
  }) = _$EnvironmentDataImpl;

  factory _EnvironmentData.fromJson(Map<String, dynamic> json) =
      _$EnvironmentDataImpl.fromJson;

  @override
  String get name;
  @override
  String get apiBaseUrl;
  @override
  bool get debugMode;
  @override
  String get appName;

  /// Create a copy of EnvironmentData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EnvironmentDataImplCopyWith<_$EnvironmentDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
