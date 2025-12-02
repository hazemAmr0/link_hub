import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class SupabaseHelper {
  static final SupabaseHelper _instance = SupabaseHelper._internal();
  factory SupabaseHelper() => _instance;
  SupabaseHelper._internal();

  // TODO: Replace with your actual Supabase project URL and anon key
  // You can get these from your Supabase dashboard at https://supabase.com/dashboard
  static const String supabaseUrl = 'https://tvhhtfemuafbskjjfstw.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR2aGh0ZmVtdWFmYnNrampmc3R3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgyMjg2MDYsImV4cCI6MjA3MzgwNDYwNn0.BzSWBrtCu1CXOrW5AKg6B6UhzLEv5y3bkK6eFt5JzXQ';

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  Future<void> init() async {
    try {
      await Supabase.initialize(
        url: supabaseUrl,
        anonKey: supabaseAnonKey,
      );
      _isInitialized = true;
      if (kDebugMode) {
        print('✅ Supabase initialized successfully');
      }
    } catch (e) {
      _isInitialized = false;
      if (kDebugMode) {
        print('❌ Failed to initialize Supabase: $e');
        print('📱 App will continue in offline mode');
      }
      // Don't rethrow - let app continue in offline mode
    }
  }

  SupabaseClient get client => Supabase.instance.client;
  
  // Check if we have internet connection and Supabase is available
  Future<bool> checkConnection() async {
    try {
      await Supabase.instance.client
          .from('profiles')
          .select('id')
          .limit(1)
          .timeout(const Duration(seconds: 5));
      return true;
    } catch (e) {
      if (kDebugMode) {
        print('🔸 No internet connection or Supabase unavailable');
      }
      return false;
    }
  }
}
