/// Constantes globales de la aplicación
class AppConstants {
  // Información de la app
  static const String appName = 'DataLab ITAM';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String attendanceCollection = 'attendance';
  static const String passesCollection = 'passes';
  static const String digitalPassesCollection = 'digital_passes';
  static const String passUsersCollection = 'pass_users';
  static const String dashboardStatsCollection = 'dashboard_stats';
  
  // Subcollections
  static const String userHours = 'user_hours';
  static const String projectActivities = 'project_activities';
  
  // Common fields
  static const String idField = 'id';
  static const String createdAtField = 'createdAt';
  static const String updatedAtField = 'updatedAt';
  static const String userIdField = 'userId';
  static const String projectIdField = 'projectId';
  
  // Shared Preferences Keys
  static const String userIdKey = 'user_id';
  static const String userTokenKey = 'user_token';
  static const String isFirstTimeKey = 'is_first_time';
  
  // URLs y endpoints
  static const String termsUrl = 'https://datalab.itam.mx/terms';
  static const String privacyUrl = 'https://datalab.itam.mx/privacy';
  
  // Configuración de QR
  static const int qrSize = 200;
  static const String qrPrefix = 'DATALAB_';
  
  // Configuración de tarjeta
  static const String cardTitle = 'DATALAB ITAM';
  static const String cardSubtitle = 'Control de Asistencia';
  static const String cardDescription = 'Tarjeta digital para registro de asistencia';
  
  // Colores principales (en hex)
  static const String primaryColorHex = '#1E3A8A'; // Azul ITAM
  static const String secondaryColorHex = '#3B82F6';
  static const String accentColorHex = '#F59E0B';
  
  // Límites
  static const int maxAttendancePerDay = 10;
  static const int qrValidityMinutes = 5;
}
