import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/profile_provider.dart';
import '../../providers/auth_provider.dart';

class ProfileListScreen extends ConsumerStatefulWidget {
  const ProfileListScreen({super.key});

  @override
  ConsumerState<ProfileListScreen> createState() => _ProfileListScreenState();
}

class _ProfileListScreenState extends ConsumerState<ProfileListScreen> {
  bool _isUploading = false;

  Future<void> _pickAndUpload(BuildContext context, WidgetRef ref) async {
    final user = ref.read(userProvider);
    if (user == null) return;

    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true, // Required to get bytes on mobile
    );

    if (result != null && result.files.single.name.isNotEmpty) {
      final fileName = result.files.single.name;
      final bytes = result.files.single.bytes;

      setState(() {
        _isUploading = true;
      });

      try {
        Uint8List uploadBytes;
        if (bytes != null) {
          uploadBytes = bytes;
        } else if (result.files.single.path != null) {
          // Fallback for mobile if withData didn't return bytes
          uploadBytes = await File(result.files.single.path!).readAsBytes();
        } else {
          throw '파일 데이터를 읽어올 수 없습니다.';
        }

        await ref
            .read(profileListProvider.notifier)
            .addProfile(fileName, uploadBytes, user.id, user.email ?? '');
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('프로필이 성공적으로 업로드되었습니다.')));
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('업로드 중 오류가 발생했습니다: $e')));
        }
      } finally {
        if (mounted) {
          setState(() {
            _isUploading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(profileListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('프로필 관리'),
        actions: [
          _isUploading
              ? const Center(
                child: Padding(
                  padding: EdgeInsets.only(right: 16.0),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ),
              )
              : IconButton(
                icon: const Icon(Icons.add),
                onPressed: () => _pickAndUpload(context, ref),
              ),
        ],
      ),
      body: profileAsync.when(
        data: (profiles) {
          if (profiles.isEmpty) {
            return const Center(
              child: Text(
                '등록된 프로필이 없습니다.\n새 프로필(PDF)을 등록해 주세요.',
                textAlign: TextAlign.center,
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(profileListProvider.notifier).loadProfiles();
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: profiles.length,
              itemBuilder: (context, index) {
              final profile = profiles[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                  title: Text(profile.name ?? '프로필 등록 필요'),
                  subtitle: Text(
                    profile.createdAt != null
                        ? '등록일: ${profile.createdAt!.year}-${profile.createdAt!.month}-${profile.createdAt!.day}'
                        : '',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.open_in_new),
                        onPressed: () async {
                          final urlStr = profile.fileUrl;
                          if (urlStr == null || urlStr.isEmpty) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('파일 URL이 없습니다.')),
                              );
                            }
                            return;
                          }
                          try {
                            final url = Uri.parse(urlStr);
                            if (await canLaunchUrl(url)) {
                              await launchUrl(
                                url,
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('파일을 열 수 없습니다: $urlStr'),
                                  ),
                                );
                              }
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('오류 발생: $e')),
                              );
                            }
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.orange,
                        ),
                        onPressed: () async {
                          final confirmed = await showDialog<bool>(
                            context: context,
                            builder:
                                (context) => AlertDialog(
                                  title: const Text('삭제'),
                                  content: const Text('정말 삭제하시겠습니까?'),
                                  actions: [
                                    TextButton(
                                      onPressed:
                                          () => Navigator.pop(context, false),
                                      child: const Text('취소'),
                                    ),
                                    ElevatedButton(
                                      onPressed:
                                          () => Navigator.pop(context, true),
                                      child: const Text('삭제'),
                                    ),
                                  ],
                                ),
                          );
                          if (confirmed == true) {
                            await ref
                                .read(profileListProvider.notifier)
                                .deleteProfile(profile);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('오류 발생: $err')),
      ),
    );
  }
}
