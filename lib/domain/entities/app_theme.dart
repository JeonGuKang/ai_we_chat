/// 앱 테마 엔티티
enum AppTheme { light, dark, system }

/// AppTheme 확장 메서드
extension AppThemeExtension on AppTheme {
  /// 테마 이름 반환
  String get name {
    switch (this) {
      case AppTheme.light:
        return '라이트 모드';
      case AppTheme.dark:
        return '다크 모드';
      case AppTheme.system:
        return '시스템 설정';
    }
  }

  /// 테마 아이콘 반환
  String get icon {
    switch (this) {
      case AppTheme.light:
        return 'light_mode';
      case AppTheme.dark:
        return 'dark_mode';
      case AppTheme.system:
        return 'settings_system_daydream';
    }
  }

  /// 테마 색상 반환
  int get color {
    switch (this) {
      case AppTheme.light:
        return 0xFFFF9800; // Orange
      case AppTheme.dark:
        return 0xFF2196F3; // Blue
      case AppTheme.system:
        return 0xFF9E9E9E; // Grey
    }
  }
}
