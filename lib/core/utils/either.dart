/// Either 타입 - 성공 또는 실패를 나타냄
abstract class Either<L, R> {
  const Either();

  /// 왼쪽 값(실패)인지 확인
  bool get isLeft => this is Left<L, R>;

  /// 오른쪽 값(성공)인지 확인
  bool get isRight => this is Right<L, R>;

  /// 왼쪽 값 반환 (실패 시)
  L get left => (this as Left<L, R>).value;

  /// 오른쪽 값 반환 (성공 시)
  R get right => (this as Right<L, R>).value;

  /// fold 메서드 - 성공/실패에 따른 처리
  T fold<T>(T Function(L left) onLeft, T Function(R right) onRight);
}

/// 왼쪽 값 (실패)
class Left<L, R> extends Either<L, R> {
  final L value;

  const Left(this.value);

  @override
  T fold<T>(T Function(L left) onLeft, T Function(R right) onRight) {
    return onLeft(value);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Left<L, R> && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}

/// 오른쪽 값 (성공)
class Right<L, R> extends Either<L, R> {
  final R value;

  const Right(this.value);

  @override
  T fold<T>(T Function(L left) onLeft, T Function(R right) onRight) {
    return onRight(value);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Right<L, R> && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}
