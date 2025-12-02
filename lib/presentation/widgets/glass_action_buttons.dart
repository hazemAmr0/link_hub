import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'package:share_plus/share_plus.dart';
import '../../core/services/url_launcher_service.dart';

class GlassActionButtons extends StatelessWidget {
  final String url;
  final String platform;
  final String? title;
  final String? description;

  const GlassActionButtons({
    super.key,
    required this.url,
    this.platform = 'Others',
    this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildGlassButton(
            context: context,
            label: 'Open',
            icon: Icons.open_in_new,
            onPressed: () => _openUrl(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildGlassButton(
            context: context,
            label: 'Copy',
            icon: Icons.copy,
            onPressed: () => _copyLink(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildGlassButton(
            context: context,
            label: 'Share',
            icon: Icons.share,
            onPressed: () => _shareLink(context),
          ),
        ),
      ],
    );
  }

  Widget _buildGlassButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: Theme.of(context).colorScheme.onSurface,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openUrl(BuildContext context) {
    if (url.isNotEmpty) {
      UrlLauncherService.openUrl(
        context: context,
        url: url,
        platform: platform,
      );
    }
  }

  void _copyLink(BuildContext context) {
    if (url.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: url));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Link copied to clipboard!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  void _shareLink(BuildContext context) async {
    if (url.isNotEmpty) {
      try {
        String shareText = url;
        
        if (title != null && title!.isNotEmpty) {
          shareText = '$title\n$url';
        }
        
        if (description != null && description!.isNotEmpty) {
          shareText = '$shareText\n\n$description';
        }

        await Share.share(
          shareText,
          subject: title ?? 'Check out this link',
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Error sharing link'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    }
  }
}