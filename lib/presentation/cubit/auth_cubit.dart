
import 'package:bloc/bloc.dart';
import '../../core/supabase_helper.dart';
import 'auth_state.dart';


class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      final response = await SupabaseHelper().client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user != null) {
        emit(AuthSuccess(userId: user.id));
      } else {
        emit(AuthFailure(error: 'Sign in failed. Please check your credentials.'));
      }
    } catch (e) {
      String errorMessage = 'Login failed. Please try again.';
      final errorString = e.toString().toLowerCase();
      
      if (errorString.contains('invalid login credentials')) {
        errorMessage = 'Invalid email or password. Please check and try again.';
      } else if (errorString.contains('email not confirmed')) {
        errorMessage = 'Please check your email and click the confirmation link before logging in.';
      } else if (errorString.contains('socketexception') || errorString.contains('network')) {
        errorMessage = 'Network error. Please check your internet connection and try again.';
      } else if (errorString.contains('timeout')) {
        errorMessage = 'Connection timeout. Please try again.';
      }
      
      print('Login error: $e'); // For debugging
      emit(AuthFailure(error: errorMessage));
    }
  }

  Future<void> signUp(String email, String password) async {
    emit(AuthLoading());
    try {
      final response = await SupabaseHelper().client.auth.signUp(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user != null) {
        // Check if email confirmation is required
        final session = response.session;
        if (session != null) {
          // User is automatically signed in (email confirmation disabled)
          emit(AuthSuccess(userId: user.id));
        } else {
          // Email confirmation required
          emit(AuthFailure(error: 'Account created! Please check your email and click the confirmation link, then try logging in.'));
        }
      } else {
        emit(AuthFailure(error: 'Sign up failed. Please try again.'));
      }
    } catch (e) {
      String errorMessage = 'Registration failed. Please try again.';
      final errorString = e.toString().toLowerCase();
      
      if (errorString.contains('already registered')) {
        errorMessage = 'This email is already registered. Please try logging in instead.';
      } else if (errorString.contains('socketexception') || errorString.contains('network')) {
        errorMessage = 'Network error. Please check your internet connection and try again.';
      }
      
      print('Sign up error: $e'); // For debugging
      emit(AuthFailure(error: errorMessage));
    }
  }

  Future<void> signOut() async {
    emit(AuthLoading());
    try {
      await SupabaseHelper().client.auth.signOut();
      emit(AuthInitial());
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }
}
