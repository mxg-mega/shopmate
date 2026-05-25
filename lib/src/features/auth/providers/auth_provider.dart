import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/app_user.dart';
import '../data/auth_repository.dart';
import '../data/user_repository.dart';

part 'auth_provider.g.dart';

@riverpod
Stream<firebase_auth.User?> firebaseUser(Ref ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
}

@riverpod
class AuthState extends _$AuthState {
  @override
  AppUser? build() {
    // Watch Firebase user changes
    final firebaseUserAsync = ref.watch(firebaseUserProvider);
    
    return firebaseUserAsync.when(
      data: (user) {
        if (user == null) return null;
        
        // Return a temporary user while fetching the role
        // The UI should handle loading if critical, or we can use FutureProvider
        _fetchAndSyncUser(user);
        return state; // Initial state might be null or old
      },
      loading: () => null,
      error: (_, _) => null,
    );
  }

  Future<void> _fetchAndSyncUser(firebase_auth.User user) async {
    final appUser = await ref.read(userRepositoryProvider).getUser(user.uid);
    final hasPhone = user.phoneNumber != null && user.phoneNumber!.isNotEmpty;
    final now = DateTime.now();

    if (appUser != null) {
      // Update phone verification status if it changed
      if (appUser.isPhoneVerified != hasPhone || appUser.phoneNumber != user.phoneNumber) {
        final updatedUser = appUser.copyWith(
          isPhoneVerified: hasPhone,
          phoneNumber: user.phoneNumber,
          updatedAt: now,
        );
        await ref.read(userRepositoryProvider).updateUser(updatedUser);
        state = updatedUser;
      } else {
        state = appUser;
      }
    } else {
      // Create a new profile
      final newUser = AppUser(
        id: user.uid,
        name: user.displayName ?? (user.email != null ? user.email!.split('@')[0] : 'Customer'),
        email: user.email ?? '',
        phoneNumber: user.phoneNumber,
        isPhoneVerified: hasPhone,
        role: UserRole.customer,
        isVerified: false,
        createdAt: now,
        updatedAt: now,
      );
      await ref.read(userRepositoryProvider).createUserProfile(newUser);
      state = newUser;
    }
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).signOut();
    state = null;
  }
}
