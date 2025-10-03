// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardStats _$DashboardStatsFromJson(Map<String, dynamic> json) =>
    DashboardStats(
      totalUsers: (json['totalUsers'] as num).toInt(),
      activeUsers: (json['activeUsers'] as num).toInt(),
      totalPasses: (json['totalPasses'] as num).toInt(),
      activePasses: (json['activePasses'] as num).toInt(),
      todayAttendance: (json['todayAttendance'] as num).toInt(),
      weekAttendance: (json['weekAttendance'] as num).toInt(),
      monthAttendance: (json['monthAttendance'] as num).toInt(),
      departmentStats: (json['departmentStats'] as List<dynamic>)
          .map((e) => DepartmentStats.fromJson(e as Map<String, dynamic>))
          .toList(),
      dailyAttendance: (json['dailyAttendance'] as List<dynamic>)
          .map((e) => DailyAttendance.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DashboardStatsToJson(DashboardStats instance) =>
    <String, dynamic>{
      'totalUsers': instance.totalUsers,
      'activeUsers': instance.activeUsers,
      'totalPasses': instance.totalPasses,
      'activePasses': instance.activePasses,
      'todayAttendance': instance.todayAttendance,
      'weekAttendance': instance.weekAttendance,
      'monthAttendance': instance.monthAttendance,
      'departmentStats': instance.departmentStats,
      'dailyAttendance': instance.dailyAttendance,
    };

DepartmentStats _$DepartmentStatsFromJson(Map<String, dynamic> json) =>
    DepartmentStats(
      department: json['department'] as String,
      userCount: (json['userCount'] as num).toInt(),
      attendanceCount: (json['attendanceCount'] as num).toInt(),
    );

Map<String, dynamic> _$DepartmentStatsToJson(DepartmentStats instance) =>
    <String, dynamic>{
      'department': instance.department,
      'userCount': instance.userCount,
      'attendanceCount': instance.attendanceCount,
    };

DailyAttendance _$DailyAttendanceFromJson(Map<String, dynamic> json) =>
    DailyAttendance(
      date: DateTime.parse(json['date'] as String),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$DailyAttendanceToJson(DailyAttendance instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'count': instance.count,
    };
