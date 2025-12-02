import 'package:flutter/material.dart';
import 'platform_badge.dart';

class LinkCard extends StatelessWidget {
  final Color platformColor;
  final String platformName;
  final String platformIcon;
  final String title;
  final String url;
  final String? note;

  const LinkCard({
    super.key,
    required this.platformColor,
    required this.platformName,
    required this.platformIcon,
    required this.title,
    required this.url,
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            platformColor.withOpacity(0.8),
            platformColor,
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: platformColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Platform Badge
            PlatformBadge(
              platformName: platformName,
              iconName: platformIcon,
            ),
            
            const Spacer(),
            
            // Title
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // URL
            Text(
              url,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            // Note (if exists)
            if (note != null && note!.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text(
                note!,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            
            const Spacer(),
          ],
        ),
      ),
    );
  }
}