import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';

class ProfileRepository {
  final SupabaseClient _client;
  ProfileRepository(this._client);

  Future<List<Profile>> getProfiles() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];
    
    final response = await _client.from('profiles').select().eq('user_id', userId).order('created_at');
    return (response as List).map((json) => Profile.fromJson(json)).toList();
  }

  Future<void> uploadProfile(String fileName, Uint8List bytes, String userId, String email) async {
    try {
      // URL encode the file name to handle Korean and special characters safely
      final encodedFileName = Uri.encodeComponent(fileName);
      final path = '$userId/${DateTime.now().millisecondsSinceEpoch}_$encodedFileName';
      
      // Upload file to bucket as bytes to avoid dart:io issues on Web
      await _client.storage.from('profiles').uploadBinary(
        path, 
        bytes,
        fileOptions: const FileOptions(contentType: 'application/pdf'),
      );
      
      // Get public URL
      final fileUrl = _client.storage.from('profiles').getPublicUrl(path);
      
      // Save metadata to DB
      await _client.from('profiles').insert({
        'user_id': userId,
        'email': email,
        'name': fileName,
        'file_url': fileUrl,
      });
    } catch (e) {
      if (e is StorageException) {
        throw '저장소 오류: ${e.message} (bucket: profiles)';
      } else if (e is PostgrestException) {
        throw '데이터베이스 오류: ${e.message}';
      }
      rethrow;
    }
  }

  Future<void> deleteProfile(Profile profile) async {
    final url = profile.fileUrl;
    final userId = profile.userId;
    if (url != null && url.isNotEmpty && userId != null) {
      try {
        final uri = Uri.parse(url);
        final path = uri.pathSegments.last;
        final userIdPath = '$userId/$path';
        await _client.storage.from('profiles').remove([userIdPath]);
      } catch (e) {
        debugPrint('Error deleting file from storage: $e');
      }
    }
    
    // Delete from DB
    await _client.from('profiles').delete().eq('id', profile.id);
  }
}

final profileRepositoryProvider = Provider((ref) => ProfileRepository(Supabase.instance.client));

final profileListProvider = StateNotifierProvider<ProfileListNotifier, AsyncValue<List<Profile>>>((ref) {
  return ProfileListNotifier(ref.watch(profileRepositoryProvider));
});

class ProfileListNotifier extends StateNotifier<AsyncValue<List<Profile>>> {
  final ProfileRepository _repository;
  ProfileListNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadProfiles();
  }

  Future<void> loadProfiles() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _repository.getProfiles());
  }

  Future<void> addProfile(String fileName, Uint8List bytes, String userId, String email) async {
    await _repository.uploadProfile(fileName, bytes, userId, email);
    await loadProfiles();
  }

  Future<void> deleteProfile(Profile profile) async {
    await _repository.deleteProfile(profile);
    await loadProfiles();
  }
}
