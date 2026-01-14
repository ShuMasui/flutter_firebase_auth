import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_firebase_auth/providers/auth_providers.dart';
import 'package:flutter_firebase_auth/routes/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';

Future<void> main() async {

  // アプリの完全な初期化を保証
  WidgetsFlutterBinding.ensureInitialized();

  // 実行している環境に応じて，アプリIDやプロジェクトIDなどを切り替える
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final app = FlutterFirebaseAuthApp();

  final scope = ProviderScope(overrides: [
    firebaseAuthInstanceProvider.overrideWithValue(FirebaseAuth.instance)
  ], child: app);

  runApp(scope);
}

class FlutterFirebaseAuthApp extends ConsumerWidget {
  const FlutterFirebaseAuthApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(routerConfig: ref.watch(goRouterProvider),);
  }
}
