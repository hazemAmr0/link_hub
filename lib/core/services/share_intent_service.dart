import 'package:http/http.dart' as http;

class ShareIntentService {
  static const String defaultTitle = 'Shared Link';
  
  /// Extract title from URL by fetching the webpage and parsing HTML
  static Future<String> extractTitleFromUrl(String url) async {
    try {
      // Validate URL format
      if (!isValidUrl(url)) {
        return generatePlatformTitle(url);
      }

      // Try to fetch the webpage
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final String html = response.body;
        
        // Try different methods to extract title
        String? title = _extractTitleFromHtml(html);
        
        if (title != null && title.isNotEmpty) {
          return _cleanTitle(title);
        }
      }
      
      // Fallback to platform-specific title
      return generatePlatformTitle(url);
      
    } catch (e) {
      print('Error extracting title from URL: $e');
      return generatePlatformTitle(url);
    }
  }
  
  /// Check if string is a valid URL
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }
  
  /// Extract title from HTML content
  static String? _extractTitleFromHtml(String html) {
    // Try Open Graph title first (used by social media platforms)
    RegExp ogTitleRegex = RegExp(r'<meta[^>]*property=.og:title.[^>]*content=.([^>]*?).[^>]*>', caseSensitive: false);
    Match? ogMatch = ogTitleRegex.firstMatch(html);
    if (ogMatch != null && ogMatch.group(1) != null) {
      return ogMatch.group(1);
    }
    
    // Try Twitter card title
    RegExp twitterTitleRegex = RegExp(r'<meta[^>]*name=.twitter:title.[^>]*content=.([^>]*?).[^>]*>', caseSensitive: false);
    Match? twitterMatch = twitterTitleRegex.firstMatch(html);
    if (twitterMatch != null && twitterMatch.group(1) != null) {
      return twitterMatch.group(1);
    }
    
    // Try regular HTML title tag
    RegExp titleRegex = RegExp(r'<title[^>]*>([^<]+)</title>', caseSensitive: false);
    Match? titleMatch = titleRegex.firstMatch(html);
    if (titleMatch != null && titleMatch.group(1) != null) {
      return titleMatch.group(1);
    }
    
    // Try meta description as fallback
    RegExp descriptionRegex = RegExp(r'<meta[^>]*name=.description.[^>]*content=.([^>]*?).[^>]*>', caseSensitive: false);
    Match? descMatch = descriptionRegex.firstMatch(html);
    if (descMatch != null && descMatch.group(1) != null) {
      String desc = descMatch.group(1)!;
      if (desc.length > 60) {
        desc = '${desc.substring(0, 57)}...';
      }
      return desc;
    }
    
    return null;
  }
  
  /// Clean and format the extracted title
  static String _cleanTitle(String title) {
    // Decode HTML entities
    title = _decodeHtmlEntities(title);
    
    // Remove extra whitespace and newlines
    title = title.replaceAll(RegExp(r'\s+'), ' ').trim();
    
    // Limit title length
    if (title.length > 100) {
      title = '${title.substring(0, 97)}...';
    }
    
    return title.isNotEmpty ? title : defaultTitle;
  }
  
  /// Generate platform-specific titles based on URL patterns
  static String generatePlatformTitle(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return defaultTitle;
    
    final host = uri.host.toLowerCase();
    
    if (host.contains('youtube.com') || host.contains('youtu.be')) {
      return 'YouTube Video';
    } else if (host.contains('facebook.com') || host.contains('fb.com')) {
      return 'Facebook Post';
    } else if (host.contains('twitter.com') || host.contains('x.com')) {
      return 'X (Twitter) Post';
    } else if (host.contains('instagram.com')) {
      return 'Instagram Post';
    } else if (host.contains('tiktok.com')) {
      return 'TikTok Video';
    } else if (host.contains('linkedin.com')) {
      return 'LinkedIn Post';
    } else if (host.contains('reddit.com')) {
      return 'Reddit Post';
    } else if (host.contains('pinterest.com')) {
      return 'Pinterest Pin';
    } else if (host.contains('github.com')) {
      return 'GitHub Repository';
    } else if (host.contains('medium.com')) {
      return 'Medium Article';
    } else {
      return '$host Link';
    }
  }
  
  /// Decode common HTML entities
  static String _decodeHtmlEntities(String text) {
    return text
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&hellip;', '...');
  }
  
  /// Extract platform name from URL
  static String extractPlatform(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return 'Others';
    
    final host = uri.host.toLowerCase();
    
    if (host.contains('youtube.com') || host.contains('youtu.be')) {
      return 'YouTube';
    } else if (host.contains('facebook.com') || host.contains('fb.com')) {
      return 'Facebook';
    } else if (host.contains('twitter.com') || host.contains('x.com')) {
      return 'Twitter';
    } else if (host.contains('instagram.com')) {
      return 'Instagram';
    } else if (host.contains('tiktok.com')) {
      return 'TikTok';
    } else if (host.contains('linkedin.com')) {
      return 'LinkedIn';
    } else if (host.contains('reddit.com')) {
      return 'Reddit';
    } else if (host.contains('pinterest.com')) {
      return 'Pinterest';
    } else if (host.contains('github.com')) {
      return 'GitHub';
    } else if (host.contains('medium.com')) {
      return 'Medium';
    } else {
      return 'Others';
    }
  }
}