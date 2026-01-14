
import 'dart:async';

abstract class AuthRepository<T> {
  
  // signInは任意の値を返却する
  FutureOr<T> signIn();
  Future<void> signOut();

}