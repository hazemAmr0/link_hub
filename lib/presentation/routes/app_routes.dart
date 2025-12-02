
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/home_screen.dart';
import '../screens/view_link_screen.dart';
import '../screens/create_link_screen.dart';
import '../screens/edit_link_screen.dart';
import '../screens/profile_screen.dart';
import '../cubit/link_cubit.dart';
import '../../core/helpers/supabase_link_helper.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String view = '/view';
  static const String create = '/create';
  static const String edit = '/edit';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case view:
        // Use the existing LinkCubit instance passed from home screen
        final args = settings.arguments as Map<String, dynamic>?;
        final linkCubit = args?['linkCubit'] as LinkCubit?;
        
        return MaterialPageRoute(
          builder: (_) => linkCubit != null
              ? BlocProvider.value(
                  value: linkCubit,
                  child: const ViewLinkScreen(),
                )
              : const ViewLinkScreen(),
          settings: settings, // Pass the settings which contain the arguments
        );
      case create:
        // Use the existing LinkCubit instance passed from home screen
        final args = (settings.arguments as Map<String, dynamic>?);
        final userId = args?['userId'] as String?;
        final linkCubit = args?['linkCubit'] as LinkCubit?;
        
        return MaterialPageRoute(
          builder: (_) => linkCubit != null
              ? BlocProvider.value(
                  value: linkCubit,
                  child: const CreateLinkScreen(),
                )
              : userId != null
                  ? BlocProvider(
                      create: (_) => LinkCubit(
                        linkHelper: SupabaseLinkHelper(),
                        userId: userId,
                      ),
                      child: const CreateLinkScreen(),
                    )
                  : const CreateLinkScreen(),
          settings: settings, // Pass the settings
        );
      case edit:
        // Use the existing LinkCubit instance passed from view screen
        final args = settings.arguments as Map<String, dynamic>?;
        final userId = args?['userId'] as String?;
        final linkCubit = args?['linkCubit'] as LinkCubit?;
        
        return MaterialPageRoute(
          builder: (_) => linkCubit != null
              ? BlocProvider.value(
                  value: linkCubit,
                  child: const EditLinkScreen(),
                )
              : userId != null
                  ? BlocProvider(
                      create: (_) => LinkCubit(
                        linkHelper: SupabaseLinkHelper(),
                        userId: userId,
                      ),
                      child: const EditLinkScreen(),
                    )
                  : const EditLinkScreen(),
          settings: settings, // Pass the settings
        );
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_) => Scaffold(
          body: Center(child: Text('No route defined for \'${settings.name}\'')),
        ));
    }
  }
}


