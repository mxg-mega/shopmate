// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppUser _$AppUserFromJson(Map<String, dynamic> json) => AppUser(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String?,
  isPhoneVerified: json['isPhoneVerified'] as bool? ?? false,
  role:
      $enumDecodeNullable(_$UserRoleEnumMap, json['role']) ?? UserRole.customer,
  photoURL: json['photoURL'] as String?,
  address: json['address'] == null
      ? null
      : Address.fromJson(json['address'] as Map<String, dynamic>),
  isVerified: json['isVerified'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  fcmToken: json['fcmToken'] as String?,
);

Map<String, dynamic> _$AppUserToJson(AppUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'phoneNumber': instance.phoneNumber,
  'isPhoneVerified': instance.isPhoneVerified,
  'role': _$UserRoleEnumMap[instance.role]!,
  'photoURL': instance.photoURL,
  'address': instance.address?.toJson(),
  'isVerified': instance.isVerified,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'fcmToken': instance.fcmToken,
};

const _$UserRoleEnumMap = {
  UserRole.customer: 'customer',
  UserRole.shopOwner: 'shopOwner',
  UserRole.driver: 'driver',
  UserRole.admin: 'admin',
};
