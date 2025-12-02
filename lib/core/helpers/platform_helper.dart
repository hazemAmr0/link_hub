class PlatformHelper {
  static const List<Map<String, dynamic>> platforms = [
    {'name': 'YouTube', 'icon': 'youtube', 'color': 0xFFFF0000},
    {'name': 'Facebook', 'icon': 'facebook', 'color': 0xFF1877F3},
    {'name': 'Twitter', 'icon': 'twitter', 'color': 0xFF1DA1F2},
    {'name': 'LinkedIn', 'icon': 'linkedin', 'color': 0xFF0A66C2},
    {'name': 'Instagram', 'icon': 'instagram', 'color': 0xFFC13584},
    {'name': 'TikTok', 'icon': 'tiktok', 'color': 0xFF000000},
    {'name': 'Reddit', 'icon': 'reddit', 'color': 0xFFFF4500},
    {'name': 'Pinterest', 'icon': 'pinterest', 'color': 0xFFE60023},
    {'name': 'GitHub', 'icon': 'github', 'color': 0xFF333333},
    {'name': 'Medium', 'icon': 'medium', 'color': 0xFF00AB6C},
    {'name': 'WhatsApp', 'icon': 'whatsapp', 'color': 0xFF25D366},
    {'name': 'Others', 'icon': 'link', 'color': 0xFF607D8B},
  ];

  static Map<String, dynamic>? getPlatform(String name) {
    return platforms.firstWhere((p) => p['name'] == name, orElse: () => platforms.last);
  }
}
