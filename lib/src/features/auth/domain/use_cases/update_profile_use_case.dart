import 'package:shopmate/src/features/auth/models/app_user.dart';

import '../../data/user_repository.dart';

class UpdateProfileUseCase {
  final UserRepository _userRepository;

  UpdateProfileUseCase(this._userRepository);

  Future<void> call(AppUser user) {
    return _userRepository.updateUser(user);
  }
}
