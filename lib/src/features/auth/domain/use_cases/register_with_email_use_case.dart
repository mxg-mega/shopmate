import 'package:firebase_auth/firebase_auth.dart';
import '../../data/auth_repository.dart';

class RegisterWithEmailUseCase {
  final AuthRepository _authRepository;

  RegisterWithEmailUseCase(this._authRepository);

  Future<UserCredential> call(String email, String password) {
    return _authRepository.createUserWithEmailAndPassword(email, password);
  }
}
