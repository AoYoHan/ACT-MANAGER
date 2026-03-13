import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'views/main_screen.dart';
import 'views/auth/login_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/supabase_provider.dart';
import 'services/notification_service.dart'; // Added import

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize date formatting for Korean locale
  await initializeDateFormatting('ko_KR', null);

  // Initialize Notification Service
  await NotificationService().init(); // Added initialization

  // IMPORTANT: Replace with your actual Supabase credentials
  await Supabase.initialize(
    url: 'https://tgdizyhpliatetojuecp.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRnZGl6eWhwbGlhdGV0b2p1ZWNwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMwOTQzNzgsImV4cCI6MjA4ODY3MDM3OH0.hz2FWHv8wsiDJxSjHrsUGWoF2TtCu6gsfTmQa6LirFc',
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'ACT MANAGER',
      theme: FlexThemeData.light(
        scheme: FlexScheme.deepBlue,
        surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
        blendLevel: 7,
        subThemesData: const FlexSubThemesData(
          blendOnLevel: 10,
          blendOnColors: false,
          useTextTheme: true,
          useM2StyleDividerInM3: true,
          alignedDropdown: true,
          useInputDecoratorThemeInDialogs: true,
          navigationBarSelectedLabelSchemeColor: SchemeColor.primary,
          navigationBarUnselectedLabelSchemeColor: SchemeColor.onSurface,
          navigationBarSelectedIconSchemeColor: SchemeColor.primary,
          navigationBarUnselectedIconSchemeColor: SchemeColor.onSurface,
          navigationBarIndicatorSchemeColor: SchemeColor.primaryContainer,
        ),
        visualDensity: FlexColorScheme.comfortablePlatformDensity,
        useMaterial3: true,
        fontFamily: GoogleFonts.outfit().fontFamily,
      ),
      darkTheme: FlexThemeData.dark(
        scheme: FlexScheme.deepBlue,
        surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
        blendLevel: 13,
        subThemesData: const FlexSubThemesData(
          blendOnLevel: 20,
          useTextTheme: true,
          useM2StyleDividerInM3: true,
          alignedDropdown: true,
          useInputDecoratorThemeInDialogs: true,
        ),
        visualDensity: FlexColorScheme.comfortablePlatformDensity,
        useMaterial3: true,
        fontFamily: GoogleFonts.outfit().fontFamily,
      ),
      themeMode: ThemeMode.light, // Set to light as requested for 'Karrot' style
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends ConsumerStatefulWidget {
  const AuthWrapper({super.key});

  @override
  ConsumerState<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends ConsumerState<AuthWrapper> {
  @override
  void initState() {
    super.initState();
    // Listen for password recovery events
    final client = ref.read(supabaseClientProvider);
    client.auth.onAuthStateChange.listen((data) {
      if (data.event == AuthChangeEvent.passwordRecovery) {
        if (mounted) {
          _showPasswordResetDialog(context);
        }
      }
    });
  }

  void _showPasswordResetDialog(BuildContext context) {
    final passwordController = TextEditingController();
    bool isSaving = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text('새 비밀번호 설정'),
            content: TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: '새로운 비밀번호를 입력하세요'),
              obscureText: true,
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(context),
                child: const Text('취소'),
              ),
              ElevatedButton(
                onPressed: isSaving ? null : () async {
                  if (passwordController.text.trim().isEmpty) return;
                  setState(() => isSaving = true);
                  try {
                    final client = ref.read(supabaseClientProvider);
                    await client.auth.updateUser(
                      UserAttributes(password: passwordController.text.trim()),
                    );
                    if (context.mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('비밀번호가 성공적으로 변경되었습니다.')),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('변경 중 오류 발생: $e')),
                      );
                    }
                  } finally {
                    if (context.mounted) setState(() => isSaving = false);
                  }
                },
                child: isSaving 
                  ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2)) 
                  : const Text('변경하기'),
              ),
            ],
          );
        }
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    return authState.when(
      data: (state) {
        if (state.session != null) {
          return const MainScreen();
        }
        return const LoginScreen();
      },
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, stack) => Scaffold(body: Center(child: Text('Error: $err'))),
    );
  }
}
