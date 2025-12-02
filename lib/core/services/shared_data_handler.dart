import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'share_intent_service.dart';
import 'global_navigator.dart';

class SharedDataHandler {
  static const MethodChannel _channel = MethodChannel('shared_data_handler');
  
  static void initialize() {
    // Listen for shared content via method channel
    _channel.setMethodCallHandler(_handleMethodCall);
    
    // Check for initial shared content when app starts
    _checkForInitialSharedContent();
  }
  
  static Future<void> _handleMethodCall(MethodCall call) async {
    if (call.method == 'onSharedContent') {
      final String sharedContent = call.arguments as String;
      await _processSharedContent(sharedContent);
    }
  }
  
  static Future<void> _checkForInitialSharedContent() async {
    try {
      final String? sharedContent = await _channel.invokeMethod('getInitialSharedContent');
      if (sharedContent != null && sharedContent.isNotEmpty) {
        // Wait a bit for the app to fully initialize
        await Future.delayed(const Duration(seconds: 2));
        await _processSharedContent(sharedContent);
      }
    } catch (e) {
      debugPrint('Error getting initial shared content: $e');
    }
  }
  
  static Future<void> _processSharedContent(String sharedContent) async {
    if (sharedContent.isEmpty) return;
    
    debugPrint("Processing shared content: $sharedContent");
    
    String url = sharedContent.trim();
    String title = 'Shared Link';
    
    // Check if it's a URL
    if (ShareIntentService.isValidUrl(url)) {
      try {
        // Extract title from URL
        title = await ShareIntentService.extractTitleFromUrl(url);
      } catch (e) {
        debugPrint('Error extracting title: $e');
        title = ShareIntentService.generatePlatformTitle(url);
      }
    } else {
      // If it's not a URL, treat as text content
      title = 'Shared Text';
      url = sharedContent; // Keep the original content
    }
    
    // Wait for app to be ready
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Navigate to create screen with pre-filled data
    GlobalNavigator.navigateToCreateLink(
      sharedUrl: url,
      sharedTitle: title,
    );
  }
}