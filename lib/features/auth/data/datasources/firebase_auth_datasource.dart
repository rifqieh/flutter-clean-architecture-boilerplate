import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../../domain/entities/user_entity.dart';

class FirebaseAuthDatasource {
  FirebaseAuthDatasource(this._firebaseAuth);

  final fb.FirebaseAuth _firebaseAuth;

  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) async {
    final fb.UserCredential credential = await _firebaseAuth
        .signInWithEmailAndPassword(email: email, password: password);
    final fb.User user = credential.user!;
    return UserEntity(id: user.uid, email: user.email ?? '');
  }

  Future<UserEntity> signUp({
    required String email,
    required String password,
  }) async {
    final fb.UserCredential credential = await _firebaseAuth
        .createUserWithEmailAndPassword(email: email, password: password);
    final fb.User user = credential.user!;
    return UserEntity(id: user.uid, email: user.email ?? '');
  }

  Future<void> signOut() => _firebaseAuth.signOut();

  Stream<UserEntity?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map((fb.User? user) {
      if (user == null) return null;
      return UserEntity(id: user.uid, email: user.email ?? '');
    });
  }
}
