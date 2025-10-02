# GUÍA DE INTEGRACIÓN - SISTEMA WALLET CON PANEL FLUTTER

## Introducción

Esta guía explica cómo integrar el sistema de pases digitales (Wallet) con tu panel web administrativo existente desarrollado en Flutter Web. La integración permite gestionar usuarios, pases y estadísticas desde tu panel actual manteniendo la compatibilidad con ambos sistemas.

## Arquitectura de Integración

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Flutter Web   │    │  Backend API    │    │   Wallet App    │
│  (Admin Panel)  │◄──►│   (Node.js)     │◄──►│   (Next.js)     │
└─────────────────┘    └─────────────────┘    └─────────────────┘
        │                       │                       │
        │                       │                       │
        └───────────────────────▼───────────────────────┘
                        Firebase Firestore
                     (Base de datos compartida)
```

## Endpoints Disponibles

### 1. Autenticación Compatible con Flutter

#### `POST /api/flutter/auth/login`
Autenticación usando email/password en texto plano (compatible con tu sistema actual).

**Request:**
```json
{
  "email": "admin@datalab.itam.mx",
  "password": "tu_password"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Autenticación exitosa",
  "data": {
    "user": {
      "id": "user_id",
      "email": "admin@datalab.itam.mx",
      "name": "Nombre Admin",
      "role": "admin",
      "status": "active"
    },
    "token": "firebase_custom_token",
    "accessToken": "firebase_custom_token",
    "tokenType": "Bearer",
    "expiresIn": 3600
  }
}
```

#### `GET /api/flutter/auth/me`
Obtener información del usuario autenticado.

**Headers:**
```
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "user_id",
      "email": "admin@datalab.itam.mx",
      "name": "Nombre Admin",
      "role": "admin",
      "status": "active",
      "studentId": null,
      "department": null
    }
  }
}
```

### 2. Gestión de Usuarios

#### `GET /api/admin/users`
Obtener lista de usuarios con filtros y paginación.

**Query Parameters:**
- `page`: Número de página (default: 1)
- `limit`: Elementos por página (default: 20)
- `search`: Búsqueda por nombre, email o studentId
- `role`: Filtrar por rol (`admin`, `student`, `all`)
- `status`: Filtrar por estado (`active`, `inactive`, `all`)
- `department`: Filtrar por departamento

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "users": [
    {
      "id": "user_id",
      "email": "user@example.com",
      "displayName": "Usuario Ejemplo",
      "role": "student",
      "isActive": true,
      "department": "Ingeniería",
      "studentId": "123456",
      "createdAt": "2024-01-01T00:00:00.000Z",
      "hasPass": true,
      "passStatus": "active",
      "passType": "monthly",
      "passExpiresAt": "2024-02-01T00:00:00.000Z"
    }
  ],
  "pagination": {
    "currentPage": 1,
    "totalPages": 5,
    "totalUsers": 100,
    "hasNext": true,
    "hasPrev": false
  }
}
```

#### `POST /api/admin/users`
Crear nuevo usuario.

**Headers:**
```
Authorization: Bearer <admin_token>
Content-Type: application/json
```

**Request:**
```json
{
  "name": "Nuevo Usuario",
  "email": "nuevo@example.com",
  "phone": "+52 55 1234 5678",
  "password": "password_temporal",
  "role": "student",
  "status": "active",
  "studentId": "789012",
  "department": "Matemáticas"
}
```

#### `PUT /api/admin/users/:userId`
Actualizar usuario existente.

#### `DELETE /api/admin/users/:userId`
Eliminar usuario y todos sus datos asociados.

### 3. Gestión de Pases

#### `GET /api/admin/passes`
Obtener todos los pases con filtros.

**Query Parameters:**
- `page`, `limit`: Paginación
- `status`: `active`, `expired`, `revoked`, `all`
- `type`: `daily`, `weekly`, `monthly`, `annual`, `all`
- `userId`: Filtrar por usuario específico

#### `POST /api/admin/users/:userId/pass`
Crear pase para usuario específico.

**Request:**
```json
{
  "type": "monthly",
  "expirationDays": 30
}
```

#### `DELETE /api/admin/passes/:passId`
Revocar pase específico.

### 4. Estadísticas y Reportes

#### `GET /api/admin/stats`
Obtener estadísticas generales del sistema.

**Response:**
```json
{
  "users": {
    "total": 150,
    "active": 140,
    "inactive": 10,
    "admins": 5,
    "members": 145
  },
  "passes": {
    "total": 120,
    "active": 100,
    "expired": 15,
    "revoked": 5
  },
  "attendance": {
    "last30Days": 2500,
    "dailyStats": [
      { "date": "2024-01-01", "count": 45 },
      { "date": "2024-01-02", "count": 52 }
    ]
  }
}
```

#### `GET /api/admin/reports/attendance`
Obtener reporte de asistencia con filtros.

**Query Parameters:**
- `startDate`: Fecha inicio (ISO 8601)
- `endDate`: Fecha fin (ISO 8601)
- `userId`: Usuario específico
- `department`: Departamento específico

## Implementación en Flutter

### 1. Configurar Cliente HTTP

```dart
// lib/core/services/api_service.dart
class ApiService {
  static const String baseUrl = 'http://localhost:3001/api';
  final Dio _dio = Dio();
  
  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Agregar token de autorización
        final token = AuthService.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));
  }
  
  // Métodos para llamadas a la API...
}
```

### 2. Servicio de Autenticación Integrado

```dart
// lib/features/auth/services/integrated_auth_service.dart
class IntegratedAuthService {
  final ApiService _apiService = GetIt.instance<ApiService>();
  
  Future<AuthResponse> authenticateUser({
    required String email,
    required String password,
  }) async {
    try {
      // Usar el endpoint compatible con Flutter
      final response = await _apiService.post('/flutter/auth/login', data: {
        'email': email,
        'password': password,
      });
      
      if (response.data['success']) {
        final userData = response.data['data'];
        final token = userData['token'];
        
        // Guardar token para futuras requests
        await _saveToken(token);
        
        return AuthResponse.success(
          user: User.fromJson(userData['user']),
          token: token,
        );
      } else {
        return AuthResponse.failure(response.data['message']);
      }
    } catch (e) {
      return AuthResponse.failure('Error de conexión');
    }
  }
  
  Future<void> _saveToken(String token) async {
    // Implementar almacenamiento seguro del token
  }
}
```

### 3. Repositorio de Usuarios Integrado

```dart
// lib/features/users/repository/integrated_users_repository.dart
class IntegratedUsersRepository implements UsersRepository {
  final ApiService _apiService = GetIt.instance<ApiService>();
  
  @override
  Future<List<User>> getUsers({
    int page = 1,
    int limit = 20,
    String? search,
    String? role,
    String? status,
    String? department,
  }) async {
    final response = await _apiService.get('/admin/users', queryParameters: {
      'page': page,
      'limit': limit,
      if (search != null) 'search': search,
      if (role != null) 'role': role,
      if (status != null) 'status': status,
      if (department != null) 'department': department,
    });
    
    final users = (response.data['users'] as List)
        .map((json) => User.fromJson(json))
        .toList();
    
    return users;
  }
  
  @override
  Future<User> createUser(CreateUserRequest request) async {
    final response = await _apiService.post('/admin/users', data: {
      'name': request.name,
      'email': request.email,
      'phone': request.phone,
      'role': request.role,
      'status': request.status,
      'studentId': request.studentId,
      'department': request.department,
    });
    
    return User.fromJson(response.data['user']);
  }
  
  // Implementar otros métodos CRUD...
}
```

### 4. Modelo de Usuario Extendido

```dart
// lib/features/users/models/user.dart
class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final String status;
  final DateTime createdAt;
  
  // Campos adicionales del sistema wallet
  final String? studentId;
  final String? department;
  final bool isActive;
  final bool? hasPass;
  final String? passStatus;
  final String? passType;
  final DateTime? passExpiresAt;
  
  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    required this.status,
    required this.createdAt,
    this.studentId,
    this.department,
    required this.isActive,
    this.hasPass,
    this.passStatus,
    this.passType,
    this.passExpiresAt,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['displayName'] ?? json['name'],
      email: json['email'],
      phone: json['phoneNumber'] ?? json['phone'],
      role: json['role'],
      status: json['status'] ?? (json['isActive'] ? 'active' : 'inactive'),
      createdAt: DateTime.parse(json['createdAt']),
      studentId: json['studentId'],
      department: json['department'],
      isActive: json['isActive'] ?? (json['status'] == 'active'),
      hasPass: json['hasPass'],
      passStatus: json['passStatus'],
      passType: json['passType'],
      passExpiresAt: json['passExpiresAt'] != null 
          ? DateTime.parse(json['passExpiresAt']) 
          : null,
    );
  }
}
```

### 5. BLoC para Gestión de Pases

```dart
// lib/features/passes/bloc/passes_bloc.dart
class PassesBloc extends Bloc<PassesEvent, PassesState> {
  final ApiService _apiService = GetIt.instance<ApiService>();
  
  PassesBloc() : super(PassesState.initial()) {
    on<LoadPasses>(_onLoadPasses);
    on<CreatePass>(_onCreatePass);
    on<RevokePass>(_onRevokePass);
  }
  
  Future<void> _onLoadPasses(LoadPasses event, Emitter<PassesState> emit) async {
    emit(state.copyWith(status: PassesStatus.loading));
    
    try {
      final response = await _apiService.get('/admin/passes', queryParameters: {
        'page': event.page,
        'limit': event.limit,
        'status': event.status,
        'type': event.type,
      });
      
      final passes = (response.data['passes'] as List)
          .map((json) => Pass.fromJson(json))
          .toList();
      
      emit(state.copyWith(
        status: PassesStatus.success,
        passes: passes,
        pagination: Pagination.fromJson(response.data['pagination']),
      ));
    } catch (e) {
      emit(state.copyWith(
        status: PassesStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
  
  Future<void> _onCreatePass(CreatePass event, Emitter<PassesState> emit) async {
    try {
      await _apiService.post('/admin/users/${event.userId}/pass', data: {
        'type': event.type,
        'expirationDays': event.expirationDays,
      });
      
      // Recargar lista de pases
      add(LoadPasses());
    } catch (e) {
      emit(state.copyWith(
        status: PassesStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
```

## Configuración de CORS

Asegúrate de que tu backend permita requests desde tu aplicación Flutter:

```typescript
// backend/src/index.ts
app.use(cors({
  origin: [
    'http://localhost:3000',      // Next.js app
    'http://localhost:8080',      // Flutter web (puerto por defecto)
    'http://localhost:3001',      // Tu puerto de Flutter si es diferente
    process.env.FRONTEND_URL || 'http://localhost:3000'
  ],
  credentials: true
}));
```

## Variables de Entorno

Agrega estas variables a tu archivo `.env` del backend:

```env
# URLs permitidas para CORS
FRONTEND_URL=http://localhost:3000
FLUTTER_WEB_URL=http://localhost:8080

# Configuración de Firebase (ya existentes)
FIREBASE_PROJECT_ID=tu-proyecto-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n..."
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-...@tu-proyecto.iam.gserviceaccount.com

# Puerto del servidor
PORT=3001
```

## Migración de Datos

Para migrar usuarios existentes del sistema Flutter al sistema Wallet:

```dart
// Llamar al endpoint de migración (solo una vez)
final response = await _apiService.post('/flutter/auth/migrate');
```

## Consideraciones de Seguridad

1. **Tokens de Autenticación**: El sistema usa Firebase Custom Tokens para mantener compatibilidad
2. **Validación de Roles**: Solo usuarios con rol `admin` pueden acceder a endpoints administrativos
3. **CORS**: Configurado para permitir solo dominios autorizados
4. **Rate Limiting**: Considera implementar rate limiting para endpoints administrativos

## Estructura de Carpetas Sugerida para Flutter

```
lib/
├── features/
│   ├── wallet_integration/
│   │   ├── models/
│   │   │   ├── pass.dart
│   │   │   └── attendance_record.dart
│   │   ├── services/
│   │   │   ├── wallet_api_service.dart
│   │   │   └── passes_service.dart
│   │   ├── bloc/
│   │   │   ├── passes_bloc.dart
│   │   │   └── wallet_stats_bloc.dart
│   │   └── screens/
│   │       ├── passes_management_screen.dart
│   │       └── wallet_dashboard_screen.dart
│   └── users/ (existente, extendido)
│       ├── models/
│       │   └── user.dart (actualizado)
│       └── repository/
│           └── integrated_users_repository.dart
└── core/
    ├── services/
    │   └── integrated_api_service.dart
    └── constants/
        └── wallet_constants.dart
```

## Próximos Pasos

1. **Implementar autenticación integrada** en tu aplicación Flutter
2. **Extender modelos existentes** con campos del sistema wallet
3. **Crear nuevas pantallas** para gestión de pases
4. **Agregar estadísticas** del sistema wallet al dashboard
5. **Implementar notificaciones** para pases próximos a expirar

## Soporte y Troubleshooting

### Errores Comunes

1. **CORS Error**: Verificar configuración de CORS en el backend
2. **Token Expired**: Implementar refresh automático de tokens
3. **Permission Denied**: Verificar que el usuario tenga rol `admin`

### Logs Útiles

El backend registra todas las operaciones administrativas. Revisar logs en:
- Consola del servidor para errores de autenticación
- Firebase Console para errores de Firestore
- Network tab del navegador para errores de API

Esta integración te permite mantener tu sistema Flutter existente mientras aprovechas las nuevas funcionalidades del sistema de pases digitales.
