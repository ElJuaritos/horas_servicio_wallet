import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'user_enums.dart';

part 'user_model.g.dart';

/// Modelo de usuario para la aplicación
@JsonSerializable()
class UserModel extends Equatable {
  final String id;
  final String email;
  final String? displayName;
  final String? phoneNumber;
  final String? photoURL;
  final String? uid; // UID de Firebase Auth
  final UserRole role;
  final UserStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? qrCode;
  final Map<String, dynamic>? metadata;

  const UserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.phoneNumber,
    this.photoURL,
    this.uid,
    this.role = UserRole.member,
    this.status = UserStatus.active,
    required this.createdAt,
    required this.updatedAt,
    this.qrCode,
    this.metadata,
  });

  /// Factory constructor para crear desde JSON
  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// Factory constructor para crear desde Firestore
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'],
      phoneNumber: data['phoneNumber'],
      photoURL: data['photoURL'],
      uid: data['uid'],
      role: UserRole.fromString(data['role'] ?? 'student'),
      status: UserStatus.fromString(data['status'] ?? 'active'),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      qrCode: data['qrCode'],
      metadata: data['metadata'],
    );
  }

  /// Convierte el modelo a formato Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'phoneNumber': phoneNumber,
      'photoURL': photoURL,
      'uid': uid,
      'role': role.value,
      'status': status.value,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'qrCode': qrCode,
      'metadata': metadata,
    };
  }

  /// Crea una copia del modelo con campos actualizados
  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? phoneNumber,
    String? photoURL,
    String? uid,
    UserRole? role,
    UserStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? qrCode,
    Map<String, dynamic>? metadata,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      photoURL: photoURL ?? this.photoURL,
      uid: uid ?? this.uid,
      role: role ?? this.role,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      qrCode: qrCode ?? this.qrCode,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Obtiene el nombre para mostrar
  String get displayNameOrEmail => displayName ?? email.split('@').first;

  /// Obtiene las iniciales del usuario
  String get initials {
    final name = displayNameOrEmail;
    if (name.isEmpty) return 'U';
    
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }

  /// Verifica si el usuario tiene un QR válido
  bool get hasValidQR => qrCode != null && qrCode!.isNotEmpty;

  /// Verifica si el usuario está activo
  bool get isActive => status == UserStatus.active;

  /// Verifica si el usuario es administrador
  bool get isAdmin => role == UserRole.admin;

  @override
  List<Object?> get props => [
    id,
    email,
    displayName,
    phoneNumber,
    photoURL,
    uid,
    role,
    status,
    createdAt,
    updatedAt,
    qrCode,
    metadata,
  ];
}
