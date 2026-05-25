import 'package:firebase_auth/firebase_auth.dart';
import '../../data/auth_repository.dart';

class LoginWithPhoneUseCase {
  final AuthRepository _authRepository;

  LoginWithPhoneUseCase(this._authRepository);

  Future<void> call({
    required String phoneNumber,
    required Function(PhoneAuthCredential) verificationCompleted,
    required Function(FirebaseAuthException) verificationFailed,
    required Function(String, int?) codeSent,
    required Function(String) codeAutoRetrievalTimeout,
  }) async {
    await _authRepository.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  Future<UserCredential> signInWithCredential(PhoneAuthCredential credential) {
    return _authRepository.signInWithCredential(credential);
  }
}
