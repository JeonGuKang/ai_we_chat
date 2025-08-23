import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../presentation/providers/app_providers.dart';
import '../../presentation/widgets/theme_selector.dart';
import '../../domain/entities/index.dart';
import '../../core/constants/app_constants.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('${AppConstants.appName} Home Page'),
        actions: [
          // 테마 변경 버튼
          const ThemeSelector(),
          // 로딩 상태 토글 버튼
          IconButton(
            onPressed: () {
              ref.read(appProvider.notifier).toggleLoading();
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
                Text('Language: ${appState.language}'),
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
                      onPressed: () {
                        ref.read(appProvider.notifier).resetAppState();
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
          ref.read(appProvider.notifier).setLoading(true);
          // TODO: 실제 작업 수행
          await Future.delayed(const Duration(seconds: 2));
          ref.read(appProvider.notifier).setLoading(false);
        },
        tooltip: 'Perform Action',
        child: const Icon(Icons.add),
      ),
    );
  }
}
