import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class GlassShareButton extends StatelessWidget {
  final String url;
  final String? title;
  final String? description;
  final VoidCallback? onPressed;
  final IconData icon;
  final String tooltip;
  final Color? iconColor;
  final double? iconSize;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;

  const GlassShareButton({
    super.key,
    required this.url,
    this.title,
    this.description,
    this.onPressed,
    this.icon = Icons.share,
    this.tooltip = 'Share link',
    this.iconColor,
    this.iconSize = 20.0,
    this.padding = const EdgeInsets.all(12.0),
    this.borderRadius = 12.0,
  });

  void _handleShare() async {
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
      
      onPressed?.call();
    } catch (e) {
      debugPrint('Error sharing link: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ]
              : [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.1),
                ],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1.0,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _handleShare,
              borderRadius: BorderRadius.circular(borderRadius),
              splashColor: Colors.white.withOpacity(0.1),
              highlightColor: Colors.white.withOpacity(0.05),
              child: Tooltip(
                message: tooltip,
                child: Padding(
                  padding: padding!,
                  child: Icon(
                    icon,
                    size: iconSize,
                    color: iconColor ?? 
                           (isDark ? Colors.white70 : Colors.black87),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Specific share button variants for common use cases
class GlassShareIconButton extends StatelessWidget {
  final String url;
  final String? title;
  final String? description;
  final VoidCallback? onPressed;

  const GlassShareIconButton({
    super.key,
    required this.url,
    this.title,
    this.description,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GlassShareButton(
      url: url,
      title: title,
      description: description,
      onPressed: onPressed,
      padding: const EdgeInsets.all(8.0),
      iconSize: 18.0,
      borderRadius: 8.0,
    );
  }
}

class GlassShareTextButton extends StatelessWidget {
  final String url;
  final String? title;
  final String? description;
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  const GlassShareTextButton({
    super.key,
    required this.url,
    this.title,
    this.description,
    this.label = 'Share',
    this.icon = Icons.share,
    this.onPressed,
  });

  void _handleShare() async {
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
      
      onPressed?.call();
    } catch (e) {
      debugPrint('Error sharing link: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ]
              : [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.1),
                ],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1.0,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _handleShare,
              borderRadius: BorderRadius.circular(12.0),
              splashColor: Colors.white.withOpacity(0.1),
              highlightColor: Colors.white.withOpacity(0.05),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 18.0,
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                    const SizedBox(width: 8.0),
                    Text(
                      label,
                      style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black87,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}