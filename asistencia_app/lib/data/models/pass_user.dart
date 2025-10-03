import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pass_user.g.dart';

/// Modelo para usuarios del sistema de pases digitales
@JsonSerializable()
class PassUser extends Equatable {
  final String uid;
  final String email;
  final String displayName;
  final String studentId;
  final String department;
  final PassUserRole role;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? passId;
  final String? qrCode;

  const PassUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.studentId,
    required this.department,
    required this.role,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.passId,
    this.qrCode,
  });

  /// Factory constructor para crear desde JSON
  factory PassUser.fromJson(Map<String, dynamic> json) => _$PassUserFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$PassUserToJson(this);

  /// Factory constructor para crear desde Firestore
  factory PassUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PassUser(
      uid: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      studentId: data['studentId'] ?? '',
      department: data['department'] ?? '',
      role: PassUserRole.fromString(data['role'] ?? 'student'),
      isActive: data['isActive'] ?? false,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      passId: data['passId'],
      qrCode: data['qrCode'],
    );
  }

  /// Convierte el modelo a formato Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'studentId': studentId,
      'department': department,
      'role': role.value,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'passId': passId,
      'qrCode': qrCode,
    };
  }

  /// Crea una copia del usuario con campos modificados
  PassUser copyWith({
    String? uid,
    String? email,
    String? displayName,
    String? studentId,
    String? department,
    PassUserRole? role,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? passId,
    String? qrCode,
  }) {
    return PassUser(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      studentId: studentId ?? this.studentId,
      department: department ?? this.department,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      passId: passId ?? this.passId,
      qrCode: qrCode ?? this.qrCode,
    );
  }

  @override
  List<Object?> get props => [
        uid,
        email,
        displayName,
        studentId,
        department,
        role,
        isActive,
        createdAt,
        updatedAt,
        passId,
        qrCode,
      ];

  @override
  String toString() {
    return 'PassUser(uid: $uid, email: $email, displayName: $displayName, role: $role)';
  }
}

/// Roles de usuario en el sistema de pases
enum PassUserRole {
  student('student', 'Estudiante'),
  staff('staff', 'Personal'),
  admin('admin', 'Administrador');

  const PassUserRole(this.value, this.displayName);
  
  final String value;
  final String displayName;

  /// Convierte desde string a enum
  static PassUserRole fromString(String value) {
    return PassUserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => PassUserRole.student,
    );
  }
}
