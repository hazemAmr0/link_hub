
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/link_cubit.dart';
import '../cubit/link_state.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_form_card.dart';
import '../widgets/glass_text_field.dart';
import '../widgets/glass_save_button.dart';
import '../widgets/platform_selector.dart';
import '../../core/helpers/validation_helper.dart';
import '../../core/helpers/platform_helper.dart';


class EditLinkScreen extends StatefulWidget {
  const EditLinkScreen({super.key});

  @override
  State<EditLinkScreen> createState() => _EditLinkScreenState();
}

class _EditLinkScreenState extends State<EditLinkScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _urlController = TextEditingController();
  final _noteController = TextEditingController();
  String? _selectedPlatform;
  String? _linkId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final link = args?['link'] ?? args;
    if (link != null) {
      _linkId = link['id']?.toString();
      _titleController.text = link['title'] ?? '';
      _urlController.text = link['url'] ?? '';
      _noteController.text = link['note'] ?? '';
      _selectedPlatform = link['platform'] ?? PlatformHelper.platforms.first['name'];
    } else {
      _selectedPlatform = PlatformHelper.platforms.first['name'];
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _urlController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _onSave() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedPlatform == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Please select a platform'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        return;
      }
      
      final data = {
        'title': _titleController.text.trim(),
        'url': _urlController.text.trim(),
        'platform': _selectedPlatform!,
        'note': _noteController.text.trim(),
      };
      context.read<LinkCubit>().updateLink(_linkId!, data);
    }
  }

  @override
  Widget build(BuildContext context) {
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
          child: BlocConsumer<LinkCubit, LinkState>(
            listener: (context, state) {
              if (state is LinkLoaded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Link updated successfully!'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
                Navigator.pop(context);
              } else if (state is LinkError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  // Glass AppBar
                  GlassAppBar(
                    title: 'Edit Link',
                    user: null,
                    link: {},
                    showActions: false,
                    onBack: () => Navigator.pop(context),
                  ),
                  
                  // Main Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            // Form Fields Card
                            Expanded(
                              child: SingleChildScrollView(
                                child: GlassFormCard(
                                  child: Column(
                                    children: [
                                      // Title Field
                                      GlassTextField(
                                        label: 'Title',
                                        hintText: 'Enter link title',
                                        controller: _titleController,
                                        validator: (v) => ValidationHelper.validateNotEmpty(v, 'Title'),
                                        prefixIcon: Icon(
                                          Icons.title,
                                          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      
                                      // URL Field
                                      GlassTextField(
                                        label: 'URL',
                                        hintText: 'Enter link URL',
                                        controller: _urlController,
                                        keyboardType: TextInputType.url,
                                        validator: (v) => ValidationHelper.validateNotEmpty(v, 'URL'),
                                        prefixIcon: Icon(
                                          Icons.link,
                                          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      
                                      // Platform Selector
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 4, bottom: 8),
                                            child: Text(
                                              'Platform',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Theme.of(context).colorScheme.onSurface,
                                              ),
                                            ),
                                          ),
                                          PlatformSelector(
                                            selectedPlatform: _selectedPlatform,
                                            onPlatformSelected: (platform) {
                                              setState(() {
                                                _selectedPlatform = platform;
                                              });
                                            },
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 24),
                                      
                                      // Note Field
                                      GlassTextField(
                                        label: 'Note (Optional)',
                                        hintText: 'Add a note about this link',
                                        controller: _noteController,
                                        maxLines: 3,
                                        prefixIcon: Icon(
                                          Icons.note,
                                          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // Update Button
                            GlassSaveButton(
                              label: 'Update Link',
                              onPressed: _onSave,
                              isLoading: state is LinkLoading,
                              icon: Icons.update,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
