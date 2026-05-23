import 'package:json_annotation/json_annotation.dart';

part 'app_user.g.dart';

enum UserRole {
  customer,
  business_owner,
  admin,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.customer:
        return 'Customer';
      case UserRole.business_owner:
        return 'Business Owner';
      case UserRole.admin:
        return 'Admin';
    }
  }
}

@JsonSerializable(explicitToJson: true)
class AppUser {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber;
  final bool isPhoneVerified;
  final UserRole role;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.isPhoneVerified = false,
    this.role = UserRole.customer,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) => 
      _$AppUserFromJson(json);
      
  Map<String, dynamic> toJson() => _$AppUserToJson(this);

  AppUser copyWith({
    String? name,
    String? email,
    String? phoneNumber,
    bool? isPhoneVerified,
    UserRole? role,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      role: role ?? this.role,
    );
  }
}
