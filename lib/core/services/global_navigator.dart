import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class GlobalNavigator {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  
  static BuildContext? get context => navigatorKey.currentContext;
  
  static void navigateToCreateLink({
    String? sharedUrl,
    String? sharedTitle,
  }) {
    if (context != null) {
      // Get current user for LinkCubit
      final user = Supabase.instance.client.auth.currentUser;
      
      Navigator.pushNamed(
        context!,
        '/create',
        arguments: {
          'sharedUrl': sharedUrl,
          'sharedTitle': sharedTitle,
          'userId': user?.id, // Add user ID for LinkCubit
        },
      );
    }
  }
}