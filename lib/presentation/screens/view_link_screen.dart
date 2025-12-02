
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/link_cubit.dart';
import '../cubit/link_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/helpers/platform_helper.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_link_display_card.dart';
import '../widgets/glass_action_buttons.dart';
import '../widgets/glass_description_card.dart';


class ViewLinkScreen extends StatelessWidget {
  const ViewLinkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final originalLink = args?['link'] ?? args;
    
    if (originalLink == null) {
      return Scaffold(
        body: const Center(child: Text('No link data.')),
      );
    }
    
    final user = Supabase.instance.client.auth.currentUser;
    
    return BlocBuilder<LinkCubit, LinkState>(
      builder: (context, state) {
        // Find the current link data from the state, fallback to original if not found
        Map<String, dynamic> link = originalLink;
        
        if (state is LinkLoaded) {
          final linkId = originalLink['id']?.toString();
          final updatedLink = state.links.firstWhere(
            (l) => l['id']?.toString() == linkId,
            orElse: () => originalLink,
          );
          link = updatedLink;
        }
        
        final platform = PlatformHelper.getPlatform(link['platform'] ?? 'Others');
        final platformColor = Color(platform?['color'] ?? 0xFF607D8B);
        
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: Theme.of(context).brightness == Brightness.dark
                    ? [
                        const Color(0xFF1A1A2E),
                        const Color(0xFF16213E),
                        const Color(0xFF0F3460),
                      ]
                    : [
                        const Color(0xFFF8F9FA),
                        const Color(0xFFE9ECEF),
                        const Color(0xFFDEE2E6),
                      ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Glass AppBar
                  GlassAppBar(
                    title: 'Link Details',
                    user: user,
                    link: link,
                  ),
                  
                  // Main Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          // Main Link Card
                          GlassLinkDisplayCard(
                            link: link,
                            platform: platform,
                            platformColor: platformColor,
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Action Buttons
                          GlassActionButtons(
                            url: link['url'] ?? '',
                            platform: link['platform'] ?? 'Others',
                            title: link['title']?.toString(),
                            description: link['note']?.toString(),
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Description/Note Section
                          GlassDescriptionCard(
                            description: (link['note'] ?? '').toString(),
                            title: 'Description',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
