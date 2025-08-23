import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'counter_provider.g.dart';

/// 카운터 상태를 관리하는 Provider
@riverpod
class Counter extends _$Counter {
  @override
  int build() {
    return 0;
  }

  /// 카운터 증가
  void increment() {
    state++;
  }

  /// 카운터 감소
  void decrement() {
    state--;
  }

  /// 카운터 리셋
  void reset() {
    state = 0;
  }

  /// 특정 값으로 설정
  void setValue(int value) {
    state = value;
  }
}
