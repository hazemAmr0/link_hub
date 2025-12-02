import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:share_plus/share_plus.dart';
import '../../core/utils/responsive_utils.dart';

class GlassCard extends StatelessWidget {
  final String title;
  final String url;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback? onTap;
  final VoidCallback? onCopy;
  final VoidCallback? onOpen;
  final VoidCallback? onShare;
  final double? width;
  final double? height;

  const GlassCard({
    super.key,
    required this.title,
    required this.url,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    this.onTap,
    this.onCopy,
    this.onOpen,
    this.onShare,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            backgroundColor.withValues(alpha: 0.3),
            backgroundColor.withValues(alpha: 0.1),
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: EdgeInsets.all(ResponsiveUtils.getResponsiveSpacing(context) * 2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Platform Icon
                    Flexible(
                      flex: 3,
                      child: Container(
                        padding: EdgeInsets.all(ResponsiveUtils.getResponsiveSpacing(context) * 1.5),
                        decoration: BoxDecoration(
                          color: iconColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          icon,
                          size: ResponsiveUtils.getResponsiveValue(
                            context,
                            mobile: 28.0,
                            tablet: 32.0,
                            desktop: 36.0,
                          ),
                          color: iconColor,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context)),
                    
                    // Title
                    Flexible(
                      flex: 2,
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: ResponsiveUtils.getResponsiveFontSize(
                            context,
                            mobile: 12.0,
                            tablet: 14.0,
                            desktop: 16.0,
                          ),
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    
                    SizedBox(height: ResponsiveUtils.getResponsiveSpacing(context)),
                    
                    // Action Buttons
                    Row(
                      children: [
                        // Copy Button
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                                width: 1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                                child: IconButton(
                                  onPressed: onCopy,
                                  icon: Icon(
                                    Icons.copy,
                                    size: ResponsiveUtils.getResponsiveValue(
                                      context,
                                      mobile: 10.0,
                                      tablet: 12.0,
                                      desktop: 14.0,
                                    ),
                                    color: Colors.white70,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 24,
                                    minHeight: 24,
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 4),

                        // Share Button
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: Colors.orange.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                                child: IconButton(
                                  onPressed: onShare ?? () => _handleShare(),
                                  icon: Icon(
                                    Icons.share,
                                    size: ResponsiveUtils.getResponsiveValue(
                                      context,
                                      mobile: 10.0,
                                      tablet: 12.0,
                                      desktop: 14.0,
                                    ),
                                    color: Colors.white,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 24,
                                    minHeight: 24,
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 4),
                        
                        // Open Button
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: iconColor.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: iconColor.withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                                child: IconButton(
                                  onPressed: onOpen,
                                  icon: Icon(
                                    Icons.open_in_new,
                                    size: ResponsiveUtils.getResponsiveValue(
                                      context,
                                      mobile: 10.0,
                                      tablet: 12.0,
                                      desktop: 14.0,
                                    ),
                                    color: Colors.white,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 24,
                                    minHeight: 24,
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  void _handleShare() async {
    try {
      String shareText = '$title\n$url';
      await Share.share(
        shareText,
        subject: title,
      );
    } catch (e) {
      debugPrint('Error sharing link: $e');
    }
  }
}