import 'package:supabase_flutter/supabase_flutter.dart';

class CloudIdentityService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> backupIdentity({
    required String username,
    required String publicId,
    required String publicKey,
    required String publicSigningKey,
    required String encryptedIdentity,
    required String passwordSalt,
  }) async {
    if (username.trim().isEmpty) {
      throw Exception("Username is required.");
    }

    if (publicId.isEmpty ||
        publicKey.isEmpty ||
        publicSigningKey.isEmpty ||
        encryptedIdentity.isEmpty ||
        passwordSalt.isEmpty) {
      throw Exception("Incomplete identity backup.");
    }

    // The row is tied to the signed-in Supabase user. The RLS policy on
    // public.users only accepts a row whose auth_user_id matches auth.uid(),
    // so this must be set on insert and the session must already exist.
    final String? authUserId = _supabase.auth.currentUser?.id;

    if (authUserId == null) {
      throw Exception("Not signed in.");
    }

    // Conflict on auth_user_id, not username. Supabase Auth
    // lowercases addresses, so signing up as 'Bob' and 'bob' is
    // the same account, but the two spellings would otherwise be
    // stored as two rows and the second insert would violate the
    // unique users_auth_user_id_idx. Merging on the Supabase user
    // keeps exactly one row per account whatever the spelling.
    await _supabase.from('users').upsert(
      {
        'username': username.trim(),
        'public_id': publicId,
        'public_key': publicKey,
        'public_signing_key': publicSigningKey,
        'encrypted_identity': encryptedIdentity,
        'password_salt': passwordSalt,
        'auth_user_id': authUserId,
      },
      onConflict: 'auth_user_id',
    );
  }

  Future<bool> usernameExists(
    String username,
  ) async {
    final cleanUsername = username.trim();

    if (cleanUsername.isEmpty) {
      return false;
    }

    // Runs as a SECURITY DEFINER RPC because direct reads of public.users are
    // limited to the signed-in user's own row. It compares case-insensitively,
    // because Supabase Auth lowercases the synthetic email address.
    final result = await _supabase.rpc(
      'username_exists',
      params: {'check_username': cleanUsername},
    );

    return result == true;
  }

  /// Looks up another account's public identity by username so a contact can
  /// be added without direct read access to public.users.
  ///
  /// Returns only username, public_key and public_signing_key. Private
  /// material is never returned by get_public_identity().
  Future<Map<String, dynamic>?> getPublicIdentity(
    String username,
  ) async {
    final cleanUsername = username.trim();

    if (cleanUsername.isEmpty) {
      return null;
    }

    final response = await _supabase.rpc(
      'get_public_identity',
      params: {'lookup_username': cleanUsername},
    );

    if (response is List && response.isNotEmpty) {
      return Map<String, dynamic>.from(response.first as Map);
    }

    return null;
  }

  /// Reads another account's public identity so this device can restore it.
  ///
  /// Only the signed-in owner can read their encrypted identity backup. The
  /// RPC filters on auth.uid(), so no username parameter is needed and no
  /// other account's data can be requested.
  Future<Map<String, dynamic>?> getUser(
    String username,
  ) async {
    final cleanUsername = username.trim();

    if (cleanUsername.isEmpty) {
      return null;
    }

    final response = await _supabase.rpc('get_my_identity');

    if (response is List && response.isNotEmpty) {
      return Map<String, dynamic>.from(response.first as Map);
    }

    return null;
  }

  Future<void> deleteUser(
    String username,
  ) async {
    final cleanUsername = username.trim();

    if (cleanUsername.isEmpty) {
      throw Exception("Username is required.");
    }

    final String? authUserId = _supabase.auth.currentUser?.id;

    if (authUserId == null) {
      throw Exception("Not signed in.");
    }

    await _supabase
        .from('users')
        .delete()
        .eq('auth_user_id', authUserId);
  }
}
