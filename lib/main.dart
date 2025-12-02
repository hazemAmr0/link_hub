
import 'package:flutter/material.dart';
import 'core/supabase_helper.dart';
import 'core/services/theme_service.dart';
import 'core/services/shared_data_handler.dart';
import 'core/services/global_navigator.dart';
import 'core/theme/app_themes.dart';
import 'presentation/routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'presentation/cubit/auth_cubit.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseHelper().init();
  await ThemeService.instance.initialize();
  
  // Initialize shared data handler for incoming shares
  SharedDataHandler.initialize();
  
  runApp(const AppProviders());
}

class AppProviders extends StatelessWidget {
  const AppProviders({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => AuthCubit()),
        // LinkCubit will be provided after login with userId
      ],
      child: const MyApp(),
    );
  }
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ThemeService.instance,
      builder: (context, _) {
        return MaterialApp(
          navigatorKey: GlobalNavigator.navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'Link Manager',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: ThemeService.instance.themeMode,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRoutes.generateRoute,
        );
      },
    );
  }
}




