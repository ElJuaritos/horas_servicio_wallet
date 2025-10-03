import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'dashboard_stats.g.dart';

/// Modelo para estadísticas del dashboard
@JsonSerializable()
class DashboardStats extends Equatable {
  final int totalUsers;
  final int activeUsers;
  final int totalPasses;
  final int activePasses;
  final int todayAttendance;
  final int weekAttendance;
  final int monthAttendance;
  final List<DepartmentStats> departmentStats;
  final List<DailyAttendance> dailyAttendance;

  const DashboardStats({
    required this.totalUsers,
    required this.activeUsers,
    required this.totalPasses,
    required this.activePasses,
    required this.todayAttendance,
    required this.weekAttendance,
    required this.monthAttendance,
    required this.departmentStats,
    required this.dailyAttendance,
  });

  /// Factory constructor para crear desde JSON
  factory DashboardStats.fromJson(Map<String, dynamic> json) => _$DashboardStatsFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$DashboardStatsToJson(this);

  /// Factory constructor para crear desde Firestore
  factory DashboardStats.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DashboardStats(
      totalUsers: data['totalUsers'] ?? 0,
      activeUsers: data['activeUsers'] ?? 0,
      totalPasses: data['totalPasses'] ?? 0,
      activePasses: data['activePasses'] ?? 0,
      todayAttendance: data['todayAttendance'] ?? 0,
      weekAttendance: data['weekAttendance'] ?? 0,
      monthAttendance: data['monthAttendance'] ?? 0,
      departmentStats: (data['departmentStats'] as List<dynamic>?)
          ?.map((e) => DepartmentStats.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      dailyAttendance: (data['dailyAttendance'] as List<dynamic>?)
          ?.map((e) => DailyAttendance.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
    );
  }

  /// Convierte el modelo a formato Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'totalUsers': totalUsers,
      'activeUsers': activeUsers,
      'totalPasses': totalPasses,
      'activePasses': activePasses,
      'todayAttendance': todayAttendance,
      'weekAttendance': weekAttendance,
      'monthAttendance': monthAttendance,
      'departmentStats': departmentStats.map((e) => e.toJson()).toList(),
      'dailyAttendance': dailyAttendance.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object> get props => [
        totalUsers,
        activeUsers,
        totalPasses,
        activePasses,
        todayAttendance,
        weekAttendance,
        monthAttendance,
        departmentStats,
        dailyAttendance,
      ];
}

/// Estadísticas por departamento
@JsonSerializable()
class DepartmentStats extends Equatable {
  final String department;
  final int userCount;
  final int attendanceCount;

  const DepartmentStats({
    required this.department,
    required this.userCount,
    required this.attendanceCount,
  });

  /// Factory constructor para crear desde JSON
  factory DepartmentStats.fromJson(Map<String, dynamic> json) => _$DepartmentStatsFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$DepartmentStatsToJson(this);

  @override
  List<Object> get props => [department, userCount, attendanceCount];
}

/// Asistencia diaria
@JsonSerializable()
class DailyAttendance extends Equatable {
  final DateTime date;
  final int count;

  const DailyAttendance({
    required this.date,
    required this.count,
  });

  /// Factory constructor para crear desde JSON
  factory DailyAttendance.fromJson(Map<String, dynamic> json) => _$DailyAttendanceFromJson(json);

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() => _$DailyAttendanceToJson(this);

  @override
  List<Object> get props => [date, count];
}
