/// Enumeraciones para el modelo de usuario

/// Roles de usuario en el sistema
enum UserRole {
  admin('admin', 'Administrador'),
  member('member', 'Miembro');

  const UserRole(this.value, this.displayName);
  
  final String value;
  final String displayName;

  /// Convierte desde string a enum
  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value,
      orElse: () => UserRole.member,
    );
  }
}

/// Estados de usuario en el sistema
enum UserStatus {
  active('active', 'Activo'),
  inactive('inactive', 'Inactivo'),
  suspended('suspended', 'Suspendido'),
  pending('pending', 'Pendiente');

  const UserStatus(this.value, this.displayName);
  
  final String value;
  final String displayName;

  /// Convierte desde string a enum
  static UserStatus fromString(String value) {
    return UserStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => UserStatus.active,
    );
  }
}
