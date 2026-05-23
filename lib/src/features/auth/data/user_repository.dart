import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/app_user.dart';

part 'user_repository.g.dart';

class UserRepository {
  final FirebaseFirestore _firestore;

  UserRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _users => _firestore.collection('users');

  Future<AppUser?> getUser(String uid) async {
    final doc = await _users.doc(uid).get();
    if (doc.exists) {
      return AppUser.fromJson({...doc.data()!, 'id': doc.id});
    }
    return null;
  }

  Future<void> createUserProfile(AppUser user) async {
    await _users.doc(user.id).set(user.toJson());
  }

  Future<void> updateUser(AppUser user) async {
    await _users.doc(user.id).update(user.toJson());
  }
}

@riverpod
UserRepository userRepository(Ref ref) {
  return UserRepository(FirebaseFirestore.instance);
}
