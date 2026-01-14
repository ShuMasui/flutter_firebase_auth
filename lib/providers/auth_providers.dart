import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_firebase_auth/repositories/auth_repository.dart';
import 'package:flutter_firebase_auth/repositories/auth_repository_firebase.dart';
import 'package:flutter_firebase_auth/viewmodels/auth_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 無理やりオーバーライド
final firebaseAuthInstanceProvider = Provider<FirebaseAuth>((ref) => throw UnimplementedError());

// インスタンスから排出されるステートの状態をStreamProviderがValueとして状態の値を配信
// Steam.broadcastを使用しなくても複数箇所でハンドリングするために
final authStateProvider = StreamProvider((ref) => ref.watch(firebaseAuthInstanceProvider).authStateChanges());

// AuthRepositoryにInstanceをDI
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authRepository = AuthRepositoryFirebase(ref.watch(firebaseAuthInstanceProvider));

  return authRepository;
});

// ViewModel自体のProvider
final authViewModelProvider = AsyncNotifierProvider(AuthViewmodel.new);
