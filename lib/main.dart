import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/providers/app_providers.dart';
import 'domain/entities/index.dart';
import 'core/constants/app_constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment file based on flavor
  const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'dev',
  );
  await dotenv.load(fileName: '.env.$environment');

  runApp(const MyApp());
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appViewModel = ref.watch(appViewModelProvider.notifier);
    final appState = ref.watch(appViewModelProvider);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),
      themeMode: _getThemeMode(appState.currentTheme),
      home: const MyHomePage(),
    );
  }

  ThemeData _buildLightTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      useMaterial3: true,
    );
  }

  ThemeData _buildDarkTheme() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
    );
  }

  ThemeMode _getThemeMode(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return ThemeMode.light;
      case AppTheme.dark:
        return ThemeMode.dark;
      case AppTheme.system:
        return ThemeMode.system;
    }
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key});

  @override
  ConsumerState<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final appViewModel = ref.watch(appViewModelProvider.notifier);
    final appState = ref.watch(appViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${AppConstants.appName} Home Page'),
        actions: [
          // 테마 변경 버튼
          PopupMenuButton<AppTheme>(
            icon: Icon(_getThemeIcon(appState.currentTheme)),
            onSelected: (AppTheme theme) async {
              await appViewModel.changeTheme(theme);
              // 테마 변경 시 시각적 피드백
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('테마가 ${theme.name}로 변경되었습니다'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              }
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
                    Icon(
                      Icons.settings_system_daydream,
                      color: Color(0xFF9E9E9E),
                    ),
                    const SizedBox(width: 8),
                    const Text('시스템 설정'),
                  ],
                ),
              ),
            ],
          ),
          // 로딩 상태 토글 버튼
          IconButton(
            onPressed: () async {
              await appViewModel.setLoading(!appState.isLoading);
            },
            icon: Icon(appState.isLoading ? Icons.pause : Icons.play_arrow),
          ),
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text('Current Theme: ${appState.currentTheme.name}'),
                Text('Language: ${appState.currentLanguage}'),
                const SizedBox(height: 20),
                const Text('You have pushed the button this many times:'),
                Text(
                  '0', // TODO: Counter 기능 추가
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        await appViewModel.resetAppState();
                      },
                      child: const Text('Reset App State'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // 로딩 인디케이터
          if (appState.isLoading)
            Container(
              color: Colors.black54,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await appViewModel.setLoading(true);
          // TODO: 실제 작업 수행
          await Future.delayed(const Duration(seconds: 2));
          await appViewModel.setLoading(false);
        },
        tooltip: 'Perform Action',
        child: const Icon(Icons.add),
      ),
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
