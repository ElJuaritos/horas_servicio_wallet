// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pass_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PassUser _$PassUserFromJson(Map<String, dynamic> json) => PassUser(
      uid: json['uid'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      studentId: json['studentId'] as String,
      department: json['department'] as String,
      role: $enumDecode(_$PassUserRoleEnumMap, json['role']),
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      passId: json['passId'] as String?,
      qrCode: json['qrCode'] as String?,
    );

Map<String, dynamic> _$PassUserToJson(PassUser instance) => <String, dynamic>{
      'uid': instance.uid,
      'email': instance.email,
      'displayName': instance.displayName,
      'studentId': instance.studentId,
      'department': instance.department,
      'role': _$PassUserRoleEnumMap[instance.role]!,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'passId': instance.passId,
      'qrCode': instance.qrCode,
    };

const _$PassUserRoleEnumMap = {
  PassUserRole.student: 'student',
  PassUserRole.staff: 'staff',
  PassUserRole.admin: 'admin',
};
