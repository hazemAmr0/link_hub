import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/app_colors.dart';

class UrlLauncherService {
  /// Open a URL intelligently:
  /// - Try native app (if supported)
  /// - Fallback to browser
  static Future<void> openUrl({
    required BuildContext context,
    required String url,
    required String platform,
  }) async {
    if (url.trim().isEmpty) {
      _showSnackBar(context, 'URL is empty', AppColors.error);
      return;
    }

    final cleanUrl = _cleanUrl(url);
    if (!_isValidUrl(cleanUrl)) {
      _showSnackBar(context, 'Invalid URL format', AppColors.error);
      return;
    }

    debugPrint('UrlLauncherService: Attempting to open $cleanUrl for platform $platform');

    try {
      final nativeUrls = _getNativeUrls(cleanUrl, platform);
      debugPrint('UrlLauncherService: Generated native URLs: $nativeUrls');

      // Try native app first
      bool launchedInNativeApp = false;
      for (final nativeUrl in nativeUrls) {
        try {
          final uri = Uri.parse(nativeUrl);
          debugPrint('UrlLauncherService: Checking if can launch $nativeUrl');
          
          // For YouTube, try different launch strategies
          if (platform.toLowerCase() == 'youtube') {
            // First try external application mode (should open in YouTube app if available)
            if (await canLaunchUrl(uri)) {
              debugPrint('UrlLauncherService: Launching YouTube URL $nativeUrl');
              final launched = await launchUrl(
                uri, 
                mode: nativeUrl.startsWith('http') 
                    ? LaunchMode.externalApplication  // For https URLs, let system decide
                    : LaunchMode.externalApplication  // For youtube:// URLs
              );
              if (launched) {
                _showSnackBar(context, 'Opened in YouTube', AppColors.success);
                launchedInNativeApp = true;
                break;
              }
            }
          } else if (platform.toLowerCase() == 'tiktok') {
            // Special handling for TikTok
            if (await canLaunchUrl(uri)) {
              debugPrint('UrlLauncherService: Launching TikTok URL $nativeUrl');
              final launched = await launchUrl(
                uri, 
                mode: LaunchMode.externalApplication
              );
              if (launched) {
                _showSnackBar(context, 'Opened in TikTok', AppColors.success);
                launchedInNativeApp = true;
                break;
              }
            }
          } else {
            // For other platforms, use standard approach
            if (await canLaunchUrl(uri)) {
              debugPrint('UrlLauncherService: Launching $nativeUrl');
              final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
              if (launched) {
                final appName = platform.toLowerCase() == 'x' ? 'X' : platform.toLowerCase();
                _showSnackBar(context, 'Opened in $appName app', AppColors.success);
                launchedInNativeApp = true;
                break;
              }
            }
          }
        } catch (e) {
          debugPrint('UrlLauncherService: Failed to launch $nativeUrl: $e');
          continue;
        }
      }

      if (!launchedInNativeApp) {
        debugPrint('UrlLauncherService: No native app available or failed to launch, trying browser');
        // For YouTube and TikTok, preserve original URL with all parameters
        if (platform.toLowerCase() == 'youtube' || platform.toLowerCase() == 'tiktok') {
          await _openInBrowser(context, url); // Use original URL to preserve parameters
        } else {
          await _openInBrowser(context, cleanUrl);
        }
      }
    } catch (e) {
      debugPrint('UrlLauncherService: General error: $e');
      _showSnackBar(context, 'Failed to open link: $e', AppColors.error);
    }
  }

  // -------------------- Helpers --------------------

  static String _cleanUrl(String url) => url.trim();

  static bool _isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && uri.host.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static List<String> _getNativeUrls(String url, String platform) {
    switch (platform.toLowerCase()) {
      case 'youtube':
        return _getYouTubeUrls(url);
      case 'facebook':
        return _getFacebookUrls(url);
      case 'twitter':
      case 'x':
        return _getTwitterUrls(url);
      case 'instagram':
        return _getInstagramUrls(url);
      case 'linkedin':
        return _getLinkedInUrls(url);
      case 'tiktok':
        return _getTikTokUrls(url);
      case 'reddit':
        return _getRedditUrls(url);
      case 'pinterest':
        return _getPinterestUrls(url);
      case 'whatsapp':
        return _getWhatsAppUrls(url);
      default:
        return [];
    }
  }

  // -------------------- Platforms --------------------

  static List<String> _getYouTubeUrls(String url) {
    final id = _extractYouTubeVideoId(url);
    if (id == null) return [];
    
    // For YouTube, prioritize the standard web URL which the app should intercept
    // This preserves video availability and parameters better than custom schemes
    List<String> urls = [];
    
    // Add the original URL if it's different from the standard format
    if (!url.contains('youtube.com/watch?v=')) {
      urls.add('https://www.youtube.com/watch?v=$id');
    } else {
      urls.add(url); // Use original URL to preserve all parameters
    }
    
    // Add fallback URLs
    urls.addAll([
      'https://m.youtube.com/watch?v=$id',   // Mobile web version
      'youtube://watch?v=$id',              // App scheme as last resort
    ]);
    
    return urls;
  }

  static List<String> _getFacebookUrls(String url) {
    if (url.contains('facebook.com')) {
      return [url.replaceFirst('https://www.facebook.com', 'fb://facewebmodal/f?href=')];
    }
    return [];
  }

  static List<String> _getTwitterUrls(String url) {
    if (!url.contains('twitter.com') && !url.contains('x.com')) return [];
    
    // Extract post/tweet ID from the URL
    final tweetId = _extractTwitterPostId(url);
    if (tweetId == null) {
      // If we can't extract tweet ID, try direct URL approach
      return [
        url.replaceAll('x.com', 'twitter.com'), // Normalize to twitter.com for app
        'twitter://status?id=${Uri.encodeComponent(url)}',
        url, // Original URL as fallback
      ];
    }
    
    // Use proper Twitter app URL schemes to open specific tweet
    return [
      'twitter://status?id=$tweetId',                    // Twitter app with tweet ID
      'https://twitter.com/i/web/status/$tweetId',       // Twitter web with tweet ID
      url.replaceAll('x.com', 'twitter.com'),           // Normalized URL
      url,                                               // Original URL
    ];
  }

  static List<String> _getInstagramUrls(String url) {
    if (!url.contains('instagram.com')) return [];

    if (url.contains('/reel/')) {
      final id = url.split('/reel/').last.split('/').first;
      return ['instagram://reel/$id'];
    } else if (url.contains('/p/')) {
      final id = url.split('/p/').last.split('/').first;
      return ['instagram://media?id=$id'];
    } else {
      final username = url.split('instagram.com/').last.split('/').first;
      return ['instagram://user?username=$username'];
    }
  }

  static List<String> _getLinkedInUrls(String url) {
    return url.contains('linkedin.com')
        ? ['linkedin://in/${url.split("linkedin.com/in/").last}']
        : [];
  }

  static List<String> _getTikTokUrls(String url) {
    if (!url.contains('tiktok.com')) return [];
    
    final videoId = _extractTikTokVideoId(url);
    
    // Always try the original URL first as TikTok app should intercept it
    List<String> urls = [url];
    
    if (videoId != null) {
      // Add specific formats if we have a video ID
      urls.addAll([
        'https://www.tiktok.com/@*/video/$videoId', // Standard web format
        'tiktok://video/$videoId', // App scheme if available
        'snssdk1233://aweme/detail/$videoId', // Alternative app scheme
      ]);
    } else {
      // Fallback URLs if we couldn't extract video ID
      urls.addAll([
        'https://www.tiktok.com${Uri.parse(url).path}', // Reconstructed URL
      ]);
    }
    
    return urls;
  }

  static List<String> _getRedditUrls(String url) {
    return url.contains('reddit.com')
        ? [url.replaceFirst('https://www.reddit.com', 'reddit://')]
        : [];
  }

  static List<String> _getPinterestUrls(String url) {
    return url.contains('pinterest.com')
        ? [url.replaceFirst('https://www.pinterest.com', 'pinterest://')]
        : [];
  }

  static List<String> _getWhatsAppUrls(String url) {
    if (url.contains('wa.me')) {
      final number = url.split('wa.me/').last;
      return ['whatsapp://send?phone=$number'];
    }
    return [];
  }

  // -------------------- Utilities --------------------

  static String? _extractYouTubeVideoId(String url) {
    final patterns = [
      // Standard YouTube URLs (youtube.com and youtu.be)
      RegExp(r'(?:youtube\.com\/watch\?v=|youtu\.be\/)([a-zA-Z0-9_-]{11})'),
      // Embedded URLs
      RegExp(r'youtube\.com\/embed\/([a-zA-Z0-9_-]{11})'),
      // Old format
      RegExp(r'youtube\.com\/v\/([a-zA-Z0-9_-]{11})'),
      // Shorts
      RegExp(r'youtube\.com\/shorts\/([a-zA-Z0-9_-]{11})'),
      // Live streams
      RegExp(r'youtube\.com\/live\/([a-zA-Z0-9_-]{11})'),
    ];
    
    for (final pattern in patterns) {
      final match = pattern.firstMatch(url);
      if (match != null && match.groupCount >= 1) {
        final videoId = match.group(1);
        // Validate YouTube video ID format (11 characters)
        if (videoId != null && videoId.length == 11) {
          return videoId;
        }
      }
    }
    return null;
  }

  static String? _extractTwitterPostId(String url) {
    // Handle both x.com and twitter.com domains
    final patterns = [
      // Standard tweet URLs: twitter.com/username/status/1234567890
      RegExp(r'(?:twitter\.com|x\.com)\/\w+\/status\/(\d+)'),
      // Direct status URLs: twitter.com/i/web/status/1234567890
      RegExp(r'(?:twitter\.com|x\.com)\/i\/web\/status\/(\d+)'),
      // Mobile URLs: mobile.twitter.com/username/status/1234567890
      RegExp(r'mobile\.(?:twitter\.com|x\.com)\/\w+\/status\/(\d+)'),
    ];
    
    for (final pattern in patterns) {
      final match = pattern.firstMatch(url);
      if (match != null && match.groupCount >= 1) {
        final postId = match.group(1);
        // Validate Twitter post ID (should be numeric and reasonable length)
        if (postId != null && postId.length >= 10 && postId.length <= 20) {
          return postId;
        }
      }
    }
    return null;
  }

  static String? _extractTikTokVideoId(String url) {
    // Handle various TikTok URL formats
    final patterns = [
      // Standard TikTok URLs: tiktok.com/@username/video/1234567890123456789
      RegExp(r'tiktok\.com\/@[^/]+\/video\/(\d+)'),
      // Short URLs: vm.tiktok.com/ABC123/
      RegExp(r'vm\.tiktok\.com\/([A-Za-z0-9]+)'),
      // Mobile URLs: m.tiktok.com/v/1234567890123456789
      RegExp(r'm\.tiktok\.com\/v\/(\d+)'),
      // Direct video URLs: tiktok.com/t/ABC123/
      RegExp(r'tiktok\.com\/t\/([A-Za-z0-9]+)'),
    ];
    
    for (final pattern in patterns) {
      final match = pattern.firstMatch(url);
      if (match != null && match.groupCount >= 1) {
        final videoId = match.group(1);
        // TikTok video IDs are usually long numeric strings or short alphanumeric codes
        if (videoId != null && videoId.length >= 3) {
          return videoId;
        }
      }
    }
    
    // If no pattern matches, try to extract from URL path
    final uri = Uri.tryParse(url);
    if (uri != null) {
      final segments = uri.pathSegments;
      if (segments.length >= 3 && segments[1] == 'video') {
        return segments[2]; // Extract video ID from path
      }
    }
    
    return null;
  }

  static Future<void> _openInBrowser(BuildContext context, String url) async {
    final finalUrl = url.startsWith('http') ? url : 'https://$url';
    
    try {
      final uri = Uri.parse(finalUrl);
      
      // Try different launch modes in order of preference
      final launchModes = [
        LaunchMode.externalApplication,
        LaunchMode.externalNonBrowserApplication,
        LaunchMode.platformDefault,
        LaunchMode.inAppWebView,
      ];
      
      for (final mode in launchModes) {
        try {
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: mode);
            _showSnackBar(context, 'Opened in browser', AppColors.success);
            return;
          }
        } catch (e) {
          debugPrint('Failed to launch with mode $mode: $e');
          continue;
        }
      }
      
      // If all else fails, try without mode specification
      await launchUrl(uri);
      _showSnackBar(context, 'Opened in browser', AppColors.success);
      
    } catch (e) {
      debugPrint('Browser launch error: $e');
      _showSnackBar(context, 'Unable to open link', AppColors.error);
    }
  }

  static void _showSnackBar(BuildContext context, String message, Color color) {
    debugPrint('UrlLauncherService: $message');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: color),
      );
    }
  }
}
