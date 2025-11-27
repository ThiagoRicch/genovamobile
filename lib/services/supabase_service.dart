import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class SupabaseService {
  // ======================
  // Instância global (singleton)
  // ======================
  static final SupabaseClient client = Supabase.instance.client;

  // ======================
  // Autenticação
  // ======================
  static Future<AuthResponse> register(
      String email, String password, String firstName, String lastName) async {
    final response = await client.auth.signUp(
      email: email,
      password: password,
    );

    if (response.user != null) {
      try {
        await client.from('profiles').insert({
          'id': response.user!.id,
          'first_name': firstName,
          'last_name': lastName,
        });
        debugPrint('DEBUG: Inserção na tabela profiles concluída.');
      } catch (dbError) {
        debugPrint('*** ERRO NA INSERÇÃO DO PERFIL ***: $dbError');
        throw Exception('Falha na inserção do perfil.');
      }
    }

    return response;
  }

  static Future<AuthResponse> login(String email, String password) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  // ======================
  // Perfil
  // ======================
  static Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final profileData =
        await client.from('profiles').select().eq('id', userId).maybeSingle();
    final email = client.auth.currentUser?.email;

    if (profileData != null) {
      final profileMap = Map<String, dynamic>.from(profileData);
      profileMap['email'] = email;
      return profileMap;
    }

    if (email != null) {
      return {'email': email, 'id': userId, 'first_name': '', 'last_name': ''};
    }

    return null;
  }

  static Future<void> updateUserProfile(
      String userId, String firstName, String lastName, String email) async {
    await client.from('profiles').update({
      'first_name': firstName,
      'last_name': lastName,
    }).eq('id', userId);

    await client.auth.updateUser(UserAttributes(email: email));
  }

  // ======================
  // Chamados
  // ======================
  static Future<List<Map<String, dynamic>>> getChamados() async {
    final data = await client
        .from('chamado_history')
        .select()
        .order('data_chamado', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  static Future<void> addChamado(
      String userId, String descricao, String categoria, String prioridade) async {
    await client.from('chamado_history').insert({
      'user_id': userId,
      'descricao': descricao,
      'categoria': categoria,
      'prioridade': prioridade,
    });
  }

  static Future<void> updateChamado(
      int id, String descricao, String categoria, String prioridade) async {
    await client.from('chamado_history').update({
      'descricao': descricao,
      'categoria': categoria,
      'prioridade': prioridade,
    }).eq('id', id);
  }

  // ======================
  // Chat
  // ======================
  static Future<List<Map<String, dynamic>>> getChatHistory(String userId) async {
    final data = await client
        .from('chat_history')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: true);
    return List<Map<String, dynamic>>.from(data);
  }

  static Future<void> addChatMessage(
      String userId, String userMessage, String aiResponse) async {
    await client.from('chat_history').insert({
      'user_id': userId,
      'user_message': userMessage,
      'ai_response': aiResponse,
    });
  }

  // ======================
  // Denúncias
  // ======================
  static Future<List<Map<String, dynamic>>> getDenuncias(String userId) async {
    final data = await client
        .from('denuncias_user')
        .select()
        .eq('user_id', userId)
        .order('data_denuncias', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

  static Future<void> addDenuncia({
    required String userId,
    required String descricao,
    required String categoria,
  }) async {
    await client.from('denuncias_user').insert({
      'user_id': userId,
      'descricao_denuncias': descricao,
      'categoria_denuncias': categoria,
    });
  }

  static Future<void> updateDenuncia({
    required int id,
    required String descricao,
    required String categoria,
  }) async {
    await client.from('denuncias_user').update({
      'descricao_denuncias': descricao,
      'categoria_denuncias': categoria,
    }).eq('id', id);
  }
}
