import 'package:firebase_auth/firebase_auth.dart';
import '../../data/auth_repository.dart';

class LoginWithEmailUseCase {
  final AuthRepository _authRepository;

  LoginWithEmailUseCase(this._authRepository);

  Future<UserCredential> call(String email, String password) {
    return _authRepository.signInWithEmailAndPassword(email, password);
  }
}
