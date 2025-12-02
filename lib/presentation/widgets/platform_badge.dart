import 'package:flutter/material.dart';

class PlatformBadge extends StatelessWidget {
  final String platformName;
  final String iconName;

  const PlatformBadge({
    super.key,
    required this.platformName,
    required this.iconName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getIconData(iconName),
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            platformName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'youtube':
        return Icons.play_arrow;
      case 'facebook':
        return Icons.facebook;
      case 'twitter':
        return Icons.alternate_email;
      case 'linkedin':
        return Icons.business;
      case 'instagram':
        return Icons.camera_alt;
      case 'tiktok':
        return Icons.music_note;
      case 'reddit':
        return Icons.forum;
      case 'pinterest':
        return Icons.push_pin;
      case 'github':
        return Icons.code;
      case 'medium':
        return Icons.article;
      case 'whatsapp':
        return Icons.chat;
      case 'link':
      default:
        return Icons.link;
    }
  }
}