// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'digital_pass.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DigitalPass _$DigitalPassFromJson(Map<String, dynamic> json) => DigitalPass(
      id: json['id'] as String,
      userId: json['userId'] as String,
      serialNumber: json['serialNumber'] as String,
      qrCode: json['qrCode'] as String,
      organizationName: json['organizationName'] as String,
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      lastUsed: json['lastUsed'] == null
          ? null
          : DateTime.parse(json['lastUsed'] as String),
    );

Map<String, dynamic> _$DigitalPassToJson(DigitalPass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'serialNumber': instance.serialNumber,
      'qrCode': instance.qrCode,
      'organizationName': instance.organizationName,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'lastUsed': instance.lastUsed?.toIso8601String(),
    };
