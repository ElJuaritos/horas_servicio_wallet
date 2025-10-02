# 📱 DataLab ITAM - Aplicación de Control de Asistencia

Una aplicación Flutter completa para el control de asistencia con tarjetas digitales, códigos QR únicos y integración con Firebase.

## 🎯 Características Principales

- ✅ **Autenticación completa** (Email, Google, teléfono)
- ✅ **Tarjeta de asistencia digital** similar a tarjetas de fidelidad
- ✅ **Código QR único** por usuario para control de asistencia
- ✅ **UI moderna y responsiva** con animaciones fluidas
- ✅ **Integración Firebase** (Auth + Firestore)
- ✅ **Arquitectura Clean** con BLoC para gestión de estado
- ⏳ **Integración con Wallet** (Apple/Google Pay) - Próximamente
- ⏳ **Sistema de notificaciones** - Próximamente

## 🛠️ Stack Tecnológico

- **Flutter** 3.24+ con Dart 3.9+
- **Firebase** (Authentication + Firestore)
- **BLoC** para gestión de estado
- **GetIt** para inyección de dependencias
- **ScreenUtil** para diseño responsivo
- **Google Fonts** para tipografía
- **QR Flutter** para generación de códigos QR

## 📦 Dependencias Principales

```yaml
dependencies:
  # Firebase
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  cloud_firestore: ^4.13.6
  
  # UI/UX
  flutter_screenutil: ^5.9.0
  google_fonts: ^6.1.0
  animations: ^2.0.8
  
  # Estado
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  get_it: ^7.6.4
  
  # QR
  qr_flutter: ^4.1.0
  qr_code_scanner: ^1.0.1
  
  # Autenticación
  google_sign_in: ^6.1.6
```

## 🚀 Configuración e Instalación

### 1. Prerrequisitos

- Flutter SDK 3.24+
- Dart SDK 3.9+
- Android Studio / VS Code
- Cuenta de Firebase
- Cuenta de desarrollador (para despliegue)

### 2. Configuración de Firebase

1. **Crear proyecto en Firebase Console**:
   - Ve a [Firebase Console](https://console.firebase.google.com/)
   - Crea un nuevo proyecto
   - Habilita Authentication y Firestore

2. **Configurar Authentication**:
   - Habilita Email/Password
   - Habilita Google Sign-In
   - Configura dominios autorizados

3. **Configurar Firestore**:
   - Crear base de datos en modo producción
   - Configurar reglas de seguridad

4. **Obtener archivos de configuración**:
   ```bash
   # Instalar FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Configurar Firebase para el proyecto
   flutterfire configure
   ```

### 3. Instalación del Proyecto

```bash
# Clonar el repositorio
git clone <repository-url>
cd asistencia_app

# Instalar dependencias
flutter pub get

# Generar archivos de código
flutter packages pub run build_runner build

# Ejecutar la aplicación
flutter run
```

### 4. Configuración de Firebase Options

Actualiza el archivo `lib/firebase_options.dart` con tus credenciales de Firebase:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'tu-android-api-key',
  appId: 'tu-android-app-id',
  messagingSenderId: 'tu-sender-id',
  projectId: 'tu-project-id',
  storageBucket: 'tu-project-id.appspot.com',
);

static const FirebaseOptions ios = FirebaseOptions(
  apiKey: 'tu-ios-api-key',
  appId: 'tu-ios-app-id',
  messagingSenderId: 'tu-sender-id',
  projectId: 'tu-project-id',
  storageBucket: 'tu-project-id.appspot.com',
  iosBundleId: 'com.datalab.itam.asistenciaApp',
);
```

## 📂 Estructura del Proyecto

```
lib/
├── core/                    # Configuraciones base
│   ├── constants/          # Constantes de la app
│   ├── theme/             # Temas y estilos
│   └── utils/             # Utilidades
├── data/                   # Capa de datos
│   ├── datasources/       # Fuentes de datos (Firebase)
│   ├── models/            # Modelos de datos
│   └── repositories/      # Implementación de repositorios
├── domain/                 # Lógica de negocio
│   ├── entities/          # Entidades del dominio
│   ├── repositories/      # Interfaces de repositorios
│   └── usecases/         # Casos de uso
├── presentation/           # UI y estado
│   ├── bloc/             # Gestión de estado (BLoC)
│   ├── pages/            # Pantallas
│   └── widgets/          # Componentes reutilizables
└── main.dart              # Punto de entrada
```

## 🎨 Diseño y UI

La aplicación implementa un diseño moderno inspirado en tarjetas de fidelidad:

### Colores Principales
- **Primario**: `#1E3A8A` (Azul ITAM)
- **Secundario**: `#3B82F6`
- **Acento**: `#F59E0B`

### Características de Diseño
- **Material Design 3** con componentes modernos
- **Tipografía Inter** para mejor legibilidad
- **Animaciones fluidas** para transiciones
- **Diseño responsivo** que se adapta a diferentes pantallas

## 🔐 Autenticación

### Métodos Soportados
1. **Email y Contraseña**
2. **Google Sign-In**
3. **Recuperación de contraseña**

### Flujo de Autenticación
1. Usuario abre la app → Splash Screen
2. Verificación de estado de autenticación
3. Si no está autenticado → Login/Register
4. Si está autenticado → Home con tarjeta de asistencia

## 📱 Funcionalidades Principales

### 1. Tarjeta de Asistencia
- Diseño similar a tarjetas de cafetería/fidelidad
- Muestra información del usuario
- Contador de asistencias con iconos visuales
- Código QR único generado automáticamente

### 2. Sistema de QR
- Generación automática de códigos QR únicos
- Almacenamiento seguro en Firestore
- Regeneración cuando sea necesario

### 3. Control de Asistencia
- Registro de entrada/salida
- Historial de asistencias
- Estadísticas personalizadas

## 🧪 Testing

```bash
# Ejecutar tests unitarios
flutter test

# Ejecutar tests de integración
flutter test integration_test/

# Análisis de código
flutter analyze
```

## 📱 Despliegue

### Android
```bash
# Generar APK
flutter build apk --release

# Generar App Bundle
flutter build appbundle --release
```

### iOS
```bash
# Generar IPA
flutter build ios --release
```

## 🤝 Contribución

1. Fork del proyecto
2. Crear rama feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Crear Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para detalles.

## 👥 Equipo

Desarrollado para **DataLab ITAM**

---

## 🔧 Solución de Problemas

### Errores Comunes

1. **Error de Firebase**: Verificar configuración en `firebase_options.dart`
2. **Error de dependencias**: Ejecutar `flutter clean && flutter pub get`
3. **Error de build_runner**: Ejecutar `flutter packages pub run build_runner clean`

### Soporte

Para soporte técnico, crear un issue en el repositorio o contactar al equipo de desarrollo.