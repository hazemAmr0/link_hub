
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:lottie/lottie.dart';
import '../../core/utils/responsive_utils.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late List<AnimationController> _charControllers;
  late List<Animation<double>> _charAnimations;
  late List<Animation<Offset>> _slideAnimations;
  final String _text = "All Links, One Place";
  
  // Colors for each character
  final List<Color> _colors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.white,
    Colors.green,
    Colors.black,
    Colors.indigo,
    Colors.purple,
    Colors.pink,
    Colors.white,
    Colors.cyan,
    Colors.orange,
    Colors.red,
    Colors.white,
    Colors.yellow,
    Colors.green,
    Colors.black,
    Colors.purple,
    Colors.pink,
    Colors.cyan,
  ];
  
  // Animation directions for each character
  final List<Offset> _directions = [
    Offset(0, -1), // top
    Offset(1, 0),  // right
    Offset(-1, 0), // left
    Offset(0, -1), // top
    Offset(1, 0),  // right
    Offset(-1, 0), // left
    Offset(0, -1), // top
    Offset(1, 0),  // right
    Offset(-1, 0), // left
    Offset(0, -1), // top
    Offset(1, 0),  // right
    Offset(-1, 0), // left
    Offset(0, -1), // top
    Offset(1, 0),  // right
    Offset(-1, 0), // left
    Offset(0, -1), // top
    Offset(1, 0),  // right
    Offset(-1, 0), // left
    Offset(0, -1), // top
    Offset(1, 0),  // right
  ];

  @override
  void initState() {
    super.initState();
    
    // Initialize individual character controllers
    _charControllers = List.generate(_text.length, (index) {
      return AnimationController(
        duration: const Duration(milliseconds: 800),
        vsync: this,
      );
    });
    
    // Initialize fade animations for each character
    _charAnimations = _charControllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeInOut),
      );
    }).toList();
    
    // Initialize slide animations for each character
    _slideAnimations = List.generate(_text.length, (index) {
      return Tween<Offset>(
        begin: _directions[index % _directions.length],
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _charControllers[index],
        curve: Curves.easeOutBack,
      ));
    });

    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Start character animations with staggered delay
    for (int i = 0; i < _charControllers.length; i++) {
      Future.delayed(Duration(milliseconds: 100 * i), () {
        if (mounted) {
          _charControllers[i].forward();
        }
      });
    }
    
    // Show splash screen for remaining time
    await Future.delayed(const Duration(milliseconds: 4000));
    
    if (!mounted) return;
    
    // Check if user is authenticated
    final session = Supabase.instance.client.auth.currentSession;
    if (session != null) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    for (var controller in _charControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Responsive dimensions
    final animationSize = ResponsiveUtils.getResponsiveValue(
      context,
      mobile: 150.0,
      tablet: 200.0,
      desktop: 250.0,
    );
    
    final fontSize = ResponsiveUtils.getResponsiveFontSize(
      context,
      mobile: 20.0,
      tablet: 28.0,
      desktop: 36.0,
    );
    
    final spacing = ResponsiveUtils.getResponsiveSpacing(context);

    return Scaffold(
      backgroundColor: Colors.blue, // Dark background
      body: ResponsiveContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lottie Animation
            Lottie.asset(
              'assets/animations/logo_animation.json',
              width: animationSize,
              height: animationSize,
              fit: BoxFit.contain,
              repeat: true,
              animate: true,
            ),
            SizedBox(height: spacing * 4),
            
            // Animated Colorful Text - Wrap for better mobile support
            Wrap(
              alignment: WrapAlignment.center,
              children: List.generate(_text.length, (index) {
                return AnimatedBuilder(
                  animation: _charControllers[index],
                  builder: (context, child) {
                    return SlideTransition(
                      position: _slideAnimations[index],
                      child: FadeTransition(
                        opacity: _charAnimations[index],
                        child: Text(
                          _text[index],
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.bold,
                            color: _colors[index % _colors.length],
                            letterSpacing: ResponsiveUtils.isMobile(context) ? 0.5 : 1.0,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
