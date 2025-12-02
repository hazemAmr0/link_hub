
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/link_cubit.dart';
import '../cubit/link_state.dart';
import '../../core/helpers/validation_helper.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/helpers/platform_helper.dart';
import 'dart:ui';


class CreateLinkScreen extends StatefulWidget {
  const CreateLinkScreen({super.key});

  @override
  State<CreateLinkScreen> createState() => _CreateLinkScreenState();
}

class _CreateLinkScreenState extends State<CreateLinkScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _urlController = TextEditingController();
  final _noteController = TextEditingController();
  String? _selectedPlatform;

  @override
  void initState() {
    super.initState();
    
    // Handle shared data if available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        final String? sharedUrl = args['sharedUrl'];
        final String? sharedTitle = args['sharedTitle'];
        
        if (sharedUrl != null && sharedUrl.isNotEmpty) {
          _urlController.text = sharedUrl;
          
          // Auto-detect platform from URL
          _selectedPlatform = _detectPlatformFromUrl(sharedUrl);
        }
        
        if (sharedTitle != null && sharedTitle.isNotEmpty) {
          _titleController.text = sharedTitle;
        }
        
        setState(() {});
      }
    });
  }

  String? _detectPlatformFromUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;
    
    final host = uri.host.toLowerCase();
    
    if (host.contains('youtube.com') || host.contains('youtu.be')) {
      return 'YouTube';
    } else if (host.contains('facebook.com') || host.contains('fb.com')) {
      return 'Facebook';
    } else if (host.contains('twitter.com') || host.contains('x.com')) {
      return 'Twitter';
    } else if (host.contains('instagram.com')) {
      return 'Instagram';
    } else if (host.contains('tiktok.com')) {
      return 'TikTok';
    } else if (host.contains('linkedin.com')) {
      return 'LinkedIn';
    } else if (host.contains('reddit.com')) {
      return 'Reddit';
    } else if (host.contains('pinterest.com')) {
      return 'Pinterest';
    } else if (host.contains('github.com')) {
      return 'GitHub';
    } else if (host.contains('medium.com')) {
      return 'Medium';
    }
    
    return null; // Will default to "Others"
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
          const SnackBar(content: Text('Please select a platform')),
        );
        return;
      }
      
      final data = {
        'title': _titleController.text.trim(),
        'url': _urlController.text.trim(),
        'platform': _selectedPlatform!,
        'note': _noteController.text.trim(),
        'created_at': DateTime.now().toIso8601String(),
      };
      context.read<LinkCubit>().addLink(data);
    }
  }

  // Modern Text Field Builder
  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
    bool isOptional = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
                letterSpacing: -0.2,
              ),
            ),
            if (isOptional)
              Container(
                margin: const EdgeInsets.only(left: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Optional',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: Colors.grey.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            validator: validator,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF1F2937),
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF3B82F6),
                  size: 20,
                ),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              errorStyle: const TextStyle(
                color: Color(0xFFEF4444),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Modern Platform Selection
  Widget _buildPlatformSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Platform',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.category_rounded,
                        color: Color(0xFF8B5CF6),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Select Platform',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildPlatformGrid(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Platform Grid
  Widget _buildPlatformGrid() {
    final platforms = [
      {'name': 'YouTube', 'icon': Icons.play_circle_fill, 'color': 0xFFFF0000},
      {'name': 'Facebook', 'icon': Icons.facebook, 'color': 0xFF1877F2},
      {'name': 'Twitter', 'icon': Icons.alternate_email, 'color': 0xFF1DA1F2},
      {'name': 'Instagram', 'icon': Icons.camera_alt, 'color': 0xFFE4405F},
      {'name': 'LinkedIn', 'icon': Icons.business_center, 'color': 0xFF0A66C2},
      {'name': 'TikTok', 'icon': Icons.music_video, 'color': 0xFF000000},
      {'name': 'GitHub', 'icon': Icons.code, 'color': 0xFF24292E},
      {'name': 'Others', 'icon': Icons.language, 'color': 0xFF6B7280},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.0,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: platforms.length,
      itemBuilder: (context, index) {
        final platform = platforms[index];
        final isSelected = _selectedPlatform == platform['name'];
        
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedPlatform = platform['name'] as String;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: isSelected 
                  ? Color(platform['color'] as int).withOpacity(0.1)
                  : Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected 
                    ? Color(platform['color'] as int)
                    : Colors.grey.withOpacity(0.2),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  platform['icon'] as IconData,
                  color: isSelected 
                      ? Color(platform['color'] as int)
                      : Colors.grey[600],
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  platform['name'] as String,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected 
                        ? Color(platform['color'] as int)
                        : Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Modern Save Button
  Widget _buildModernSaveButton(LinkState state) {
    final isLoading = state is LinkLoading;
    
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : _onSave,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                else
                  const Icon(
                    Icons.save_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                const SizedBox(width: 12),
                Text(
                  isLoading ? 'Saving...' : 'Save Link',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          // Modern App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.arrow_back, color: Colors.black87),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Create Link',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFFF8F9FA),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Form Content
          SliverToBoxAdapter(
            child: BlocConsumer<LinkCubit, LinkState>(
              listener: (context, state) {
                if (state is LinkLoaded) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 12),
                          Text('Link created successfully!'),
                        ],
                      ),
                      backgroundColor: const Color(0xFF10B981),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.all(16),
                    ),
                  );
                  Navigator.pop(context);
                } else if (state is LinkError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.white),
                          const SizedBox(width: 12),
                          Expanded(child: Text(state.error)),
                        ],
                      ),
                      backgroundColor: const Color(0xFFEF4444),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.all(16),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return Padding(
                  padding: ResponsiveUtils.getResponsivePadding(context),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title Field
                        _buildModernTextField(
                          controller: _titleController,
                          label: 'Title',
                          hint: 'Give your link a memorable title',
                          icon: Icons.title_rounded,
                          validator: (v) => ValidationHelper.validateNotEmpty(v, 'Title'),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // URL Field
                        _buildModernTextField(
                          controller: _urlController,
                          label: 'URL',
                          hint: 'https://example.com',
                          icon: Icons.link_rounded,
                          keyboardType: TextInputType.url,
                          validator: (v) => ValidationHelper.validateNotEmpty(v, 'URL'),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Platform Selection
                        _buildPlatformSection(),
                        
                        const SizedBox(height: 32),
                        
                        // Notes Field
                        _buildModernTextField(
                          controller: _noteController,
                          label: 'Notes',
                          hint: 'Add some notes about this link (optional)',
                          icon: Icons.note_rounded,
                          maxLines: 4,
                          isOptional: true,
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Save Button
                        _buildModernSaveButton(state),
                        
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
