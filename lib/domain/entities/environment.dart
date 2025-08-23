import 'package:freezed_annotation/freezed_annotation.dart';

part 'environment.freezed.dart';
part 'environment.g.dart';

/// 환경 설정 엔티티
@freezed
class Environment with _$Environment {
  const factory Environment({
    required String name,
    required String apiBaseUrl,
    @Default(false) bool debugMode,
    required String appName,
  }) = _Environment;

  factory Environment.fromJson(Map<String, dynamic> json) =>
      _$EnvironmentFromJson(json);
}
