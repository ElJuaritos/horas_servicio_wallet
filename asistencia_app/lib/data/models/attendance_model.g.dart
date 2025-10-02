// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceModel _$AttendanceModelFromJson(Map<String, dynamic> json) =>
    AttendanceModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      userEmail: json['userEmail'] as String,
      userName: json['userName'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      location: json['location'] as String,
      notes: json['notes'] as String?,
      type: $enumDecodeNullable(_$AttendanceTypeEnumMap, json['type']) ??
          AttendanceType.scan,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$AttendanceModelToJson(AttendanceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'userEmail': instance.userEmail,
      'userName': instance.userName,
      'timestamp': instance.timestamp.toIso8601String(),
      'location': instance.location,
      'notes': instance.notes,
      'type': _$AttendanceTypeEnumMap[instance.type]!,
      'metadata': instance.metadata,
    };

const _$AttendanceTypeEnumMap = {
  AttendanceType.scan: 'scan',
  AttendanceType.checkin: 'checkin',
  AttendanceType.checkout: 'checkout',
};
