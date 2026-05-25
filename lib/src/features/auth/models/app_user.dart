import 'package:json_annotation/json_annotation.dart';
import 'address.dart';

part 'app_user.g.dart';

enum UserRole {
  customer,
  shopOwner,
  driver,
  admin,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.customer:
        return 'Customer';
      case UserRole.shopOwner:
        return 'Shop Owner';
      case UserRole.driver:
        return 'Driver';
      case UserRole.admin:
        return 'Admin';
    }
  }

  String get jsonValue {
    switch (this) {
      case UserRole.customer:
        return 'customer';
      case UserRole.shopOwner:
        return 'shop_owner';
      case UserRole.driver:
        return 'driver';
      case UserRole.admin:
        return 'admin';
    }
  }

  static UserRole fromJsonValue(String value) {
    switch (value) {
      case 'customer':
        return UserRole.customer;
      case 'shop_owner':
        return UserRole.shopOwner;
      case 'driver':
        return UserRole.driver;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.customer;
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
  final String? photoURL;
  final Address? address;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? fcmToken;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.isPhoneVerified = false,
    this.role = UserRole.customer,
    this.photoURL,
    this.address,
    this.isVerified = false,
    required this.createdAt,
    required this.updatedAt,
    this.fcmToken,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  Map<String, dynamic> toJson() => _$AppUserToJson(this);

  AppUser copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    bool? isPhoneVerified,
    UserRole? role,
    String? photoURL,
    Address? address,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? fcmToken,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      role: role ?? this.role,
      photoURL: photoURL ?? this.photoURL,
      address: address ?? this.address,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      fcmToken: fcmToken ?? this.fcmToken,
    );
  }
}
