import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/index.dart';
import 'models/index.dart';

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
    final environmentData = ref.watch(environmentProvider);
    final appState = ref.watch(appStateProvider);

    return MaterialApp(
      title: environmentData.appName,
      debugShowCheckedModeBanner: environmentData.debugMode,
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
    final counter = ref.watch(counterProvider);
    final appState = ref.watch(appStateProvider);
    final environmentData = ref.watch(environmentProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${environmentData.appName} Home Page'),
        actions: [
          // 테마 토글 버튼
          PopupMenuButton<AppTheme>(
            icon: Icon(_getThemeIcon(appState.currentTheme)),
            onSelected: (AppTheme theme) {
              ref.read(appStateProvider.notifier).setTheme(theme);
              // 테마 변경 시 시각적 피드백
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('테마가 ${_getThemeName(theme)}로 변경되었습니다'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem<AppTheme>(
                value: AppTheme.light,
                child: Row(
                  children: [
                    Icon(Icons.light_mode, color: Colors.orange),
                    const SizedBox(width: 8),
                    const Text('라이트 모드'),
                  ],
                ),
              ),
              PopupMenuItem<AppTheme>(
                value: AppTheme.dark,
                child: Row(
                  children: [
                    Icon(Icons.dark_mode, color: Colors.blue),
                    const SizedBox(width: 8),
                    const Text('다크 모드'),
                  ],
                ),
              ),
              PopupMenuItem<AppTheme>(
                value: AppTheme.system,
                child: Row(
                  children: [
                    Icon(Icons.settings_system_daydream, color: Colors.grey),
                    const SizedBox(width: 8),
                    const Text(
                      '시스템ㄴㅁㅇㄹㅁㅇㄴㄹㅁㅇㄴㄹㅁㄴㅇㄹㅁㄴㄹㅇㅁㄴㅇㄹㅁㄴㅇㄹㅁㄴㅇㄹㄴㅇㄹㅁㄹㅁㅇㄴㄹㄴㅁㅇ 설정',
                    ),
                  ],
                ),
              ),
            ],
          ),
          // 디버그 모드 토글 버튼
          IconButton(
            onPressed: () {
              ref.read(environmentProvider.notifier).toggleDebugMode();
            },
            icon: Icon(
              environmentData.debugMode
                  ? Icons.bug_report
                  : Icons.bug_report_outlined,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text('Environment: ${environmentData.name}'),
                Text('API URL: ${environmentData.apiBaseUrl}'),
                const SizedBox(height: 20),
                const Text(
                  'You have pushㄴㅁㅇㄹㅁㄴㅇㄹㄴㅁㅇㄹㄴㅁㅇㄹㅁㄴㅇㄹㄴㅇㄹㅇㄴㅁㄹㄴㅇㄹed the button this many times:',
                ),
                Text(
                  '$counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        ref.read(counterProvider.notifier).decrement();
                      },
                      child: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(counterProvider.notifier).reset();
                      },
                      child: const Text('Reset'),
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
        onPressed: () {
          ref.read(counterProvider.notifier).increment();
        },
        tooltip: 'Increment',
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

  String _getThemeName(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return '라이트 모드';
      case AppTheme.dark:
        return '다크 모드';
      case AppTheme.system:
        return '시스템 설정';
    }
  }
}
