
import 'dart:async';

import 'package:flutter_firebase_auth/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// AsyncNotifierはNotifier
class AuthViewmodel extends AsyncNotifier<void>{

  @override
  FutureOr<void> build() => null;

  // PopupするGoogleのSSO
  Future<void> signInWithGoogle() async {
    await ref.watch(authRepositoryProvider).signIn();
  }

  // Firebase Authにおけるサインアウト処理
  Future<void> signOut() async {
    await ref.watch(authRepositoryProvider).signOut();
  }
  
  
}