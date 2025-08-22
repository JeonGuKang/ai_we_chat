import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environment { development, production }

class AppEnvironment {
  static Environment get current {
    switch (dotenv.env['ENVIRONMENT']) {
      case 'production':
      case 'prod':
        return Environment.production;
      case 'development':
      case 'dev':
      default:
        return Environment.development;
    }
  }

  static String get appName => dotenv.env['APP_NAME'] ?? 'AI WeChat';
  
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? 'https://localhost:3000';
  
  static bool get debugMode => dotenv.env['DEBUG_MODE']?.toLowerCase() == 'true';
  
  static String get logLevel => dotenv.env['LOG_LEVEL'] ?? 'info';
  
  static bool get isProduction => current == Environment.production;
  
  static bool get isDevelopment => current == Environment.development;
  
  // Bundle ID for iOS (to show different package names)
  static String get bundleId {
    if (isProduction) {
      return 'com.strongbulb.ai.wechat.aiWeChat';
    } else {
      return 'com.strongbulb.ai.wechat.aiWeChat.dev';
    }
  }
  
  // Package name for Android (handled by flavors automatically)
  static String get packageName {
    if (isProduction) {
      return 'com.strongbulb.ai.wechat.ai_we_chat';
    } else {
      return 'com.strongbulb.ai.wechat.ai_we_chat.dev';
    }
  }
}