import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:ui';
import '../cubit/link_cubit.dart';
import 'delete_dialog.dart';

class GlassAppBar extends StatelessWidget {
  final String title;
  final User? user;
  final Map<String, dynamic> link;
  final VoidCallback? onBack;
  final bool showActions;

  const GlassAppBar({
    super.key,
    required this.title,
    required this.user,
    required this.link,
    this.onBack,
    this.showActions = true,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.1),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.2),
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          child: Row(
            children: [
              // Back Button
              _buildGlassButton(
                context: context,
                icon: Icons.arrow_back,
                onPressed: onBack ?? () => Navigator.pop(context),
              ),
              
              const SizedBox(width: 16),
              
              // Title
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              
              // Edit Button
              if (showActions) ...[
                _buildGlassButton(
                  context: context,
                  icon: Icons.edit,
                  onPressed: () => _handleEdit(context),
                ),
                
                const SizedBox(width: 12),
                
                // Delete Button
                _buildGlassButton(
                  context: context,
                  icon: Icons.delete,
                  isDestructive: true,
                  onPressed: () => DeleteDialog.show(context: context, link: link),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassButton({
    required BuildContext context,
    required IconData icon,
    required VoidCallback onPressed,
    bool isDestructive = false,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isDestructive
                ? Theme.of(context).colorScheme.errorContainer.withValues(alpha: 0.2)
                : Theme.of(context).colorScheme.surface.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDestructive
                  ? Theme.of(context).colorScheme.error.withValues(alpha: 0.3)
                  : Theme.of(context).colorScheme.outline.withValues(alpha: 0.1),
            ),
          ),
          child: IconButton(
            icon: Icon(
              icon,
              color: isDestructive
                  ? Theme.of(context).colorScheme.error
                  : Theme.of(context).colorScheme.onSurface,
              size: 20,
            ),
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }

  void _handleEdit(BuildContext context) async {
    if (user != null) {
      await Navigator.pushNamed(
        context,
        '/edit',
        arguments: {
          'userId': user!.id,
          'link': link,
          'linkCubit': context.read<LinkCubit>(),
        },
      );
    }
  }
}