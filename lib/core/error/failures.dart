import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// 기본 Failure 클래스
@freezed
class Failure with _$Failure {
  const factory Failure.serverFailure({required String message, String? code}) =
      ServerFailure;

  const factory Failure.cacheFailure({required String message}) = CacheFailure;

  const factory Failure.networkFailure({required String message}) =
      NetworkFailure;

  const factory Failure.validationFailure({
    required String message,
    Map<String, String>? errors,
  }) = ValidationFailure;

  const factory Failure.unknownFailure({required String message}) =
      UnknownFailure;
}
