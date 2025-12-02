import 'package:flutter/material.dart';
import '../../core/helpers/platform_helper.dart';

class PlatformSelector extends StatelessWidget {
  final String? selectedPlatform;
  final Function(String) onPlatformSelected;

  const PlatformSelector({
    super.key,
    this.selectedPlatform,
    required this.onPlatformSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Platform',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
              childAspectRatio: 1,
            ),
            itemCount: PlatformHelper.platforms.length,
            itemBuilder: (context, index) {
              final platform = PlatformHelper.platforms[index];
              final isSelected = selectedPlatform == platform['name'];
              final platformColor = Color(platform['color']);
              
              return GestureDetector(
                onTap: () => onPlatformSelected(platform['name']),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? platformColor.withOpacity(0.1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: isSelected 
                        ? Border.all(color: platformColor, width: 2)
                        : null,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: platformColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          _getIconData(platform['icon']),
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        platform['name'],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected ? platformColor : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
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