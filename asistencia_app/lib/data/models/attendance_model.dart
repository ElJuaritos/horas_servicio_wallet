import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attendance_model.g.dart';

/// Modelo de registro de asistencia
@JsonSerializable()
class AttendanceModel extends Equatable {
  final String id;
  final String userId;
  final String userEmail;
  final String? userName;
  final DateTime timestamp;
  final String location;
  final String? notes;
  final AttendanceType type;
  final Map<String, dynamic>? metadata;

  const AttendanceModel({
    required this.id,
    required this.userId,
    required this.userEmail,
    this.userName,
    required this.timestamp,
    required this.location,
    this.notes,
    this.type = AttendanceType.scan,
    this.metadata,
  });

  /// Factory constructor para crear desde JSON
  factory AttendanceModel.fromJson(Map<String, dynamic> json) => _$AttendanceModelFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$AttendanceModelToJson(this);

  /// Factory constructor para crear desde Firestore
  factory AttendanceModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AttendanceModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      userEmail: data['userEmail'] ?? '',
      userName: data['userName'],
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      location: data['location'] ?? '',
      notes: data['notes'],
      type: AttendanceType.values.firstWhere(
        (e) => e.name == data['type'],
        orElse: () => AttendanceType.scan,
      ),
      metadata: data['metadata'],
    );
  }

  /// Convierte el modelo a formato Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'userEmail': userEmail,
      'userName': userName,
      'timestamp': Timestamp.fromDate(timestamp),
      'location': location,
      'notes': notes,
      'type': type.name,
      'metadata': metadata,
    };
  }

  /// Crea una copia del modelo con campos actualizados
  AttendanceModel copyWith({
    String? id,
    String? userId,
    String? userEmail,
    String? userName,
    DateTime? timestamp,
    String? location,
    String? notes,
    AttendanceType? type,
    Map<String, dynamic>? metadata,
  }) {
    return AttendanceModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
      timestamp: timestamp ?? this.timestamp,
      location: location ?? this.location,
      notes: notes ?? this.notes,
      type: type ?? this.type,
      metadata: metadata ?? this.metadata,
    );
  }

  /// Obtiene la fecha formateada
  String get formattedDate {
    return '${timestamp.day.toString().padLeft(2, '0')}/'
           '${timestamp.month.toString().padLeft(2, '0')}/'
           '${timestamp.year}';
  }

  /// Obtiene la hora formateada
  String get formattedTime {
    return '${timestamp.hour.toString().padLeft(2, '0')}:'
           '${timestamp.minute.toString().padLeft(2, '0')}';
  }

  /// Obtiene la fecha y hora formateadas
  String get formattedDateTime => '$formattedDate $formattedTime';

  @override
  List<Object?> get props => [
    id,
    userId,
    userEmail,
    userName,
    timestamp,
    location,
    notes,
    type,
    metadata,
  ];
}

/// Tipos de asistencia
enum AttendanceType {
  scan, // Escaneo simple de QR
  checkin,
  checkout,
}

/// Extensión para obtener el texto del tipo de asistencia
extension AttendanceTypeExtension on AttendanceType {
  String get displayName {
    switch (this) {
      case AttendanceType.scan:
        return 'Escaneo';
      case AttendanceType.checkin:
        return 'Entrada';
      case AttendanceType.checkout:
        return 'Salida';
    }
  }

  String get icon {
    switch (this) {
      case AttendanceType.scan:
        return '📱';
      case AttendanceType.checkin:
        return '🟢';
      case AttendanceType.checkout:
        return '🔴';
    }
  }
}
