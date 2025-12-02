import 'package:supabase_flutter/supabase_flutter.dart';
import '../supabase_helper.dart';

class SupabaseLinkHelper {
  final SupabaseClient _client = SupabaseHelper().client;

Future<List<Map<String, dynamic>>> fetchLinks() async {
  final userId = _client.auth.currentUser!.id; // خد uid من السيشن
  final response = await _client
      .from('links')
      .select()
      .eq('user_id', userId)
      .order('created_at', ascending: false);

  return List<Map<String, dynamic>>.from(response);
}


 Future<void> addLink(Map<String, dynamic> data) async {
  try {
    final userId = _client.auth.currentUser!.id; // خُد uid بتاع المستخدم الحالي

    await _client.from('links').insert({
      ...data, // البيانات اللي جايالك
      'user_id': userId, // ضيف uid
    });
  } catch (e) {
    if (e.toString().contains('42501') || e.toString().contains('row-level security')) {
      throw Exception(
        'Permission denied: Please check your database security settings. You may need to set up Row Level Security policies for the links table.',
      );
    }
    rethrow;
  }
}


  Future<void> updateLink(String id, Map<String, dynamic> data) async {
    await _client.from('links').update(data).eq('id', id);
  }

  Future<void> deleteLink(String id) async {
    await _client.from('links').delete().eq('id', id);
  }
}
