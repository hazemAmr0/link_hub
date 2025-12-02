import 'package:flutter/material.dart';
import 'dart:ui';

class GlassLinkDisplayCard extends StatelessWidget {
  final Map<String, dynamic> link;
  final Map<String, dynamic>? platform;
  final Color platformColor;

  const GlassLinkDisplayCard({
    super.key,
    required this.link,
    required this.platform,
    required this.platformColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            children: [
              // Platform Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: platformColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: platformColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  _getPlatformIcon(platform?['icon'] ?? 'link'),
                  size: 40,
                  color: platformColor,
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Platform Name
              Text(
                link['platform'] ?? 'Unknown',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              
              const SizedBox(height: 12),
              
              // Title
              Text(
                link['title'] ?? 'Untitled Link',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              // URL in Blue
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.blue.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  link['url'] ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getPlatformIcon(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'instagram':
        return Icons.camera_alt;
      case 'youtube':
        return Icons.play_circle_fill;
      case 'twitter':
        return Icons.alternate_email;
      case 'facebook':
        return Icons.facebook;
      case 'linkedin':
        return Icons.work;
      case 'github':
        return Icons.code;
      case 'tiktok':
        return Icons.music_note;
      case 'pinterest':
        return Icons.push_pin;
      case 'reddit':
        return Icons.forum;
      case 'discord':
        return Icons.chat;
      case 'telegram':
        return Icons.send;
      case 'whatsapp':
        return Icons.message;
      default:
        return Icons.link;
    }
  }
}