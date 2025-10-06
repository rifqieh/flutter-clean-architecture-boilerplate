import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._firebaseAuthDatasource);

  final FirebaseAuthDatasource _firebaseAuthDatasource;

  @override
  Future<UserEntity> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _firebaseAuthDatasource.signIn(email: email, password: password);
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
  }) {
    return _firebaseAuthDatasource.signUp(email: email, password: password);
  }

  @override
  Future<void> signOut() => _firebaseAuthDatasource.signOut();

  @override
  Stream<UserEntity?> authStateChanges() =>
      _firebaseAuthDatasource.authStateChanges();
}
