// lib/config/env.dart
import 'package:flutter/foundation.dart';
class Env {
  // Supply local development keys via --dart-define; never commit credentials.
  static const String alphaVantageKey = String.fromEnvironment('ALPHA_VANTAGE_API_KEY');
  static const String newsApiKey = String.fromEnvironment('NEWS_API_KEY');
  
  // API Endpoints
  static const String alphaVantageBase = 'https://www.alphavantage.co/query';
  static const String newsApiBase = 'https://newsapi.org/v2/everything';
  
  // Cache duration (15 minutes to avoid hitting API limits)
  // Stock prices don't change that rapidly, so we can cache longer
  static const Duration cacheDuration = Duration(minutes: 15);
  
  // News cache duration (60 minutes - news changes slower)
  static const Duration newsCacheDuration = Duration(minutes: 60);
  // Enable/disable real API (set to false to use mock data during development)
  static const bool useRealApi = alphaVantageKey != '' && newsApiKey != '';
  
  // Debug logging
  static const bool enableDebugLogs = true;
  
  static void log(String message) {
    if (enableDebugLogs) {
     debugPrint('🔧 [StockAPI] $message');
    }
  }
}