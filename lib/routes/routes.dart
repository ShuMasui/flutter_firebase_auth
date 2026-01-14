import 'dart:async'; // 追加
import 'package:flutter/material.dart';
import 'package:flutter_firebase_auth/providers/auth_providers.dart';
import 'package:flutter_firebase_auth/views/home_screen.dart';
import 'package:flutter_firebase_auth/views/login_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final _key = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  // Streamをwatchするのではなく，InstranceをWatchする
  // これはStreamの値変化に応じてGoRouterがリビルドするのを防ぐため
  // Steramの値変化はRedirectの発火にのみ用いられるべきである
  final firebaseAuth = ref.watch(firebaseAuthInstanceProvider);

  return GoRouter(
    initialLocation: LoginScreen.path,
    debugLogDiagnostics: true,
    navigatorKey: _key,
    
    refreshListenable: GoRouterRefreshStream(firebaseAuth.authStateChanges()),
    
    routes: [
      GoRoute(
        path: HomeScreen.path,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: LoginScreen.path,
        builder: (context, state) => const LoginScreen(),
      ),
    ],
    redirect: (context, state) {
      // redirectが呼び出されるタイミングは2つ
      // streamが新しい値を流した時
      // 強制的に画面遷移された時
      final currentUser = firebaseAuth.currentUser;
      final isAuth = currentUser != null;

      final currentPath = state.matchedLocation;

      final isLoginScreen = currentPath == LoginScreen.path;

      // ログイン済みの場合
      if (isAuth) {
        // ログイン画面にいるならホームへ飛ばす
        if (isLoginScreen) {
          return HomeScreen.path;
        }
      } 
      // 未ログインの場合
      else {
        // ホーム画面などにいるならログイン画面へ戻す
        if (!isLoginScreen) {
          return LoginScreen.path;
        }
      }

      return null;
    },
  );
});

// 【修正点3】StreamをListenableに変換するクラスを追加
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.listen(
      (_) => notifyListeners(),
    );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}