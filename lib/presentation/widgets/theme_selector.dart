import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/providers/app_providers.dart';
import '../../domain/entities/app_theme.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appProvider);

    return PopupMenuButton<AppTheme>(
      icon: Icon(_getThemeIcon(appState.currentTheme)),
      onSelected: (AppTheme theme) {
        ref.read(appProvider.notifier).changeTheme(theme);
        // 테마 변경 시 시각적 피드백
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('테마가 ${theme.name}로 변경되었습니다'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<AppTheme>(
          value: AppTheme.light,
          child: Row(
            children: [
              Icon(Icons.light_mode, color: Color(0xFFFF9800)),
              const SizedBox(width: 8),
              const Text('라이트 모드'),
            ],
          ),
        ),
        PopupMenuItem<AppTheme>(
          value: AppTheme.dark,
          child: Row(
            children: [
              Icon(Icons.dark_mode, color: Color(0xFF2196F3)),
              const SizedBox(width: 8),
              const Text('다크 모드'),
            ],
          ),
        ),
        PopupMenuItem<AppTheme>(
          value: AppTheme.system,
          child: Row(
            children: [
              Icon(Icons.settings_system_daydream, color: Color(0xFF9E9E9E)),
              const SizedBox(width: 8),
              const Text('시스템 설정'),
            ],
          ),
        ),
      ],
    );
  }

  IconData _getThemeIcon(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return Icons.light_mode;
      case AppTheme.dark:
        return Icons.dark_mode;
      case AppTheme.system:
        return Icons.settings_system_daydream;
    }
  }
}
