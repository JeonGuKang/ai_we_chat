// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'environment_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$environmentHash() => r'e5a12ce5527a519cdd4ea389ca2fa419ce3f3f79';

/// 환경 설정을 관리하는 Provider
///
/// Copied from [Environment].
@ProviderFor(Environment)
final environmentProvider =
    AutoDisposeNotifierProvider<Environment, EnvironmentData>.internal(
      Environment.new,
      name: r'environmentProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$environmentHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$Environment = AutoDisposeNotifier<EnvironmentData>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
