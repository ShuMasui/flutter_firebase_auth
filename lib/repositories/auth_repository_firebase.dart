import 'package:flutter_firebase_auth/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryFirebase extends AuthRepository<User?> {

  final FirebaseAuth _instance;
  AuthRepositoryFirebase(this._instance);

  @override
  Future<User?> signIn() async {

    // GoogleAuthProviderを使ってPopUpを使ってSignIn処理を行う
    // 今回はWebのみを対象としての開発のため，この処理でOK

    GoogleAuthProvider googleAuthProvider = GoogleAuthProvider();

    // signin処理はこの部分で行う
    return (await _instance.signInWithPopup(googleAuthProvider)).user;
  }

  @override
  Future<void> signOut() async {
    // サインアウト処理をラップ
    await _instance.signOut();

  }


}