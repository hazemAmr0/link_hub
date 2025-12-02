
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:link_hub/presentation/routes/app_routes.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../cubit/link_cubit.dart';
import '../cubit/link_state.dart';
import '../../core/helpers/supabase_link_helper.dart';
import '../../core/helpers/platform_helper.dart';
import '../../core/services/url_launcher_service.dart';
import '../widgets/glass_card.dart';
import '../widgets/glass_chip.dart';
import '../../core/utils/responsive_utils.dart';
import 'dart:ui';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return BlocProvider(
      create: (_) => LinkCubit(linkHelper: SupabaseLinkHelper(), userId: user.id)..fetchLinks(),
      child: _HomeScreenBody(),
    );
  }
}

class _HomeScreenBody extends StatefulWidget {
  @override
  State<_HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<_HomeScreenBody> {
  String _selectedPlatform = 'All';

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFF1A1B2E),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.link, color: Colors.blueGrey),
            const SizedBox(width: 8),
            Text(
              'LinkHub',
              style: TextStyle(
                color: Colors.white54,
                fontWeight: FontWeight.bold,
                fontSize: ResponsiveUtils.getResponsiveFontSize(
                  context,
                  mobile: 18.0,
                  tablet: 20.0,
                  desktop: 22.0,
                ),
              ),
            ),
          ],
        ),
          
        actions: [
         
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: IconButton(
                  icon: const Icon(Icons.account_circle, color: Colors.white),
                  onPressed: () => Navigator.pushNamed(context, '/profile'),
                  tooltip: 'Profile',
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1B2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
            ],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<LinkCubit, LinkState>(
            builder: (context, state) {
              if (state is LinkLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                );
              }

              if (state is LinkError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 64, color: Colors.white70),
                      const SizedBox(height: 16),
                      Text(
                        'Error: ${state.error}',
                        style: const TextStyle(color: Colors.white70, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }

              if (state is LinkLoaded) {
                final allLinks = state.links;
                final filteredLinks = _selectedPlatform == 'All' 
                    ? allLinks 
                    : allLinks.where((link) => link['platform'] == _selectedPlatform).toList();

                return Column(
                  children: [
                    const SizedBox(height: 20),
                    // Filter Chips
                    SizedBox(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        children: [
                          GlassChip(
                            label: 'All',
                            icon: Icons.apps,
                            isSelected: _selectedPlatform == 'All',
                            onTap: () => setState(() => _selectedPlatform = 'All'),
                          ),
                          const SizedBox(width: 12),
                          ...PlatformHelper.platforms.map((platform) => Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: GlassChip(
                              label: platform['name'],
                              isSelected: _selectedPlatform == platform['name'],
                              selectedColor: Color(platform['color']),
                              onTap: () => setState(() => _selectedPlatform = platform['name']),
                            ),
                          )),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // Links Grid
                    Expanded(
                      child: filteredLinks.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(32),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: const Icon(
                                      Icons.link_off,
                                      size: 64,
                                      color: Colors.white54,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  const Text(
                                    'No links found',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Add your first link using the + button',
                                    style: TextStyle(
                                      color: Colors.white54,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : ResponsiveContainer(
                              child: GridView.builder(
                                padding: ResponsiveUtils.getResponsivePadding(context),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: ResponsiveUtils.getResponsiveColumns(context),
                                  childAspectRatio: ResponsiveUtils.isMobile(context) ? 0.75 : 0.8,
                                  crossAxisSpacing: ResponsiveUtils.getResponsiveSpacing(context),
                                  mainAxisSpacing: ResponsiveUtils.getResponsiveSpacing(context),
                                ),
                              itemCount: filteredLinks.length,
                              itemBuilder: (context, index) {
                                final link = filteredLinks[index];
                                final platform = PlatformHelper.getPlatform(link['platform'] ?? 'Others');
                                
                                return GlassCard(
                                  title: link['title'] ?? 'Untitled',
                                  url: link['url'] ?? '',
                                  icon: _getPlatformIcon(platform?['icon']),
                                  iconColor: Color(platform?['color'] ?? 0xFF607D8B),
                                  backgroundColor: Color(platform?['color'] ?? 0xFF607D8B),
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    '/view',
                                    arguments: {
                                      'link': link,
                                      'linkCubit': context.read<LinkCubit>(),
                                    },
                                  ),
                                  onCopy: () => _copyLink(context, link['url'] ?? ''),
                                  onOpen: () => _openLink(context, link['url'] ?? '', link['platform'] ?? ''),
                                  onShare: () => _shareLink(context, link['title'] ?? 'Untitled', link['url'] ?? ''),
                                );
                              },
                            ),
                          ),
                    ),
                  ],
                );
              }

              return const Center(
                child: Text(
                  'Something went wrong',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF54d3c2)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: FloatingActionButton(
              backgroundColor: Colors.transparent,
              elevation: 0,
              onPressed: () async {
                if (user != null) {
                  await Navigator.pushNamed(
                    context,
                    '/create',
                    arguments: {
                      'userId': user.id,
                      'linkCubit': context.read<LinkCubit>(),
                    },
                  );
                }
              },
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Copy link to clipboard
  void _copyLink(BuildContext context, String url) async {
    if (url.isNotEmpty) {
      await Clipboard.setData(ClipboardData(text: url));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Link copied to clipboard'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  // Open link in browser/app
  void _openLink(BuildContext context, String url, String platform) async {
    if (url.isNotEmpty) {
      try {
        await UrlLauncherService.openUrl(
          context: context,
          url: url,
          platform: platform,
        );
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error opening link: $e')),
          );
        }
      }
    }
  }

  // Share link
  void _shareLink(BuildContext context, String title, String url) async {
    if (url.isNotEmpty) {
      try {
        String shareText = '$title\n$url';
        await Share.share(
          shareText,
          subject: title,
        );
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error sharing link: $e')),
          );
        }
      }
    }
  }

  IconData _getPlatformIcon(String? iconName) {
    switch (iconName) {
      case 'youtube':
        return Icons.ondemand_video;
      case 'facebook':
        return Icons.facebook;
      case 'twitter':
        return Icons.alternate_email;
      case 'linkedin':
        return Icons.business_center;
      case 'instagram':
        return Icons.camera_alt;
      case 'tiktok':
        return Icons.music_note;
      case 'reddit':
        return Icons.reddit;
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
