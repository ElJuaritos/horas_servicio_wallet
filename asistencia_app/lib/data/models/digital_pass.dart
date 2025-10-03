import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'digital_pass.g.dart';

/// Modelo para pases digitales del sistema DataLab ITAM
@JsonSerializable()
class DigitalPass extends Equatable {
  final String id;
  final String userId;
  final String serialNumber;
  final String qrCode;
  final String organizationName;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastUsed;

  const DigitalPass({
    required this.id,
    required this.userId,
    required this.serialNumber,
    required this.qrCode,
    required this.organizationName,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.lastUsed,
  });

  /// Factory constructor para crear desde JSON
  factory DigitalPass.fromJson(Map<String, dynamic> json) => _$DigitalPassFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$DigitalPassToJson(this);

  /// Factory constructor para crear desde Firestore
  factory DigitalPass.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DigitalPass(
      id: doc.id,
      userId: data['userId'] ?? '',
      serialNumber: data['serialNumber'] ?? '',
      qrCode: data['qrCode'] ?? '',
      organizationName: data['organizationName'] ?? '',
      isActive: data['isActive'] ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastUsed: (data['lastUsed'] as Timestamp?)?.toDate(),
    );
  }

  /// Convierte el modelo a formato Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'serialNumber': serialNumber,
      'qrCode': qrCode,
      'organizationName': organizationName,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'lastUsed': lastUsed != null ? Timestamp.fromDate(lastUsed!) : null,
    };
  }

  /// Crea una copia del pase digital con campos modificados
  DigitalPass copyWith({
    String? id,
    String? userId,
    String? serialNumber,
    String? qrCode,
    String? organizationName,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastUsed,
  }) {
    return DigitalPass(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      serialNumber: serialNumber ?? this.serialNumber,
      qrCode: qrCode ?? this.qrCode,
      organizationName: organizationName ?? this.organizationName,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastUsed: lastUsed ?? this.lastUsed,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        serialNumber,
        qrCode,
        organizationName,
        isActive,
        createdAt,
        updatedAt,
        lastUsed,
      ];

  @override
  String toString() {
    return 'DigitalPass(id: $id, userId: $userId, serialNumber: $serialNumber, isActive: $isActive)';
  }
}
