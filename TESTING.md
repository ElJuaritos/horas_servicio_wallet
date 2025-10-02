# 🧪 Guía de Pruebas - DataLab ITAM Wallet

Esta guía te ayudará a probar el sistema completo paso a paso.

## 🚀 Configuración Rápida para Pruebas

### Opción 1: Prueba Rápida con Firebase Emulators (Recomendado)

```bash
# 1. Instalar dependencias
npm install

# 2. Instalar Firebase CLI globalmente
npm install -g firebase-tools

# 3. Configurar Firebase (solo la primera vez)
firebase login
firebase init emulators
# Selecciona: Authentication, Firestore
# Puertos por defecto: Auth (9099), Firestore (8080)

# 4. Iniciar emuladores
firebase emulators:start --only auth,firestore
```

### Opción 2: Configuración Mínima con Firebase Real

Si prefieres usar Firebase real (más rápido para empezar):

1. **Crear proyecto Firebase**:
   - Ve a [Firebase Console](https://console.firebase.google.com/)
   - Crea un proyecto nuevo
   - Habilita Authentication (Email/Password)
   - Crea Firestore Database (modo test)

2. **Configurar variables de entorno**:

```bash
# Backend - crear backend/.env
PORT=3001
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
JWT_SECRET=test-secret-key-for-development-only
FIREBASE_ADMIN_PROJECT_ID=tu-project-id
FIREBASE_ADMIN_CLIENT_EMAIL=firebase-adminsdk-xxxxx@tu-project-id.iam.gserviceaccount.com
FIREBASE_ADMIN_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nTU_CLAVE_AQUI\n-----END PRIVATE KEY-----\n"
```

```bash
# Frontend - crear web/.env.local
NEXT_PUBLIC_FIREBASE_API_KEY=tu-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=tu-project-id.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=tu-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=tu-project-id.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=123456789
NEXT_PUBLIC_FIREBASE_APP_ID=1:123456789:web:abcdef123456
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

## 🏃‍♂️ Ejecutar el Sistema

### Método 1: Todo junto (Recomendado)

```bash
# Desde la raíz del proyecto
npm run dev
```

### Método 2: Por separado

```bash
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend  
cd web
npm run dev
```

## ✅ Verificaciones Básicas

### 1. Verificar Backend

Abre en tu navegador: `http://localhost:3001/health`

Deberías ver:
```json
{
  "status": "OK",
  "message": "Wallet Pass Service is running",
  "timestamp": "2024-01-01T00:00:00.000Z",
  "version": "1.0.0"
}
```

### 2. Verificar Frontend

Abre: `http://localhost:3000`

Deberías ver la página de inicio con:
- Header con logo "DataLab ITAM"
- Botones "Iniciar Sesión" y "Registrarse"
- Secciones de características y cómo funciona

## 🧪 Casos de Prueba

### Caso 1: Registro de Usuario

1. **Ir a registro**: `http://localhost:3000/auth/register`

2. **Llenar formulario**:
   ```
   Nombre: Juan Pérez García
   Email: juan.perez@itam.mx
   Contraseña: Test123456
   Confirmar: Test123456
   ID Estudiante: 123456
   Departamento: Ciencias de la Computación
   Rol: Estudiante
   ✅ Aceptar términos
   ```

3. **Resultado esperado**:
   - Redirección a `/dashboard`
   - Mensaje de éxito
   - Usuario visible en Firebase Console

### Caso 2: Inicio de Sesión

1. **Ir a login**: `http://localhost:3000/auth/login`

2. **Usar credenciales**:
   ```
   Email: juan.perez@itam.mx
   Contraseña: Test123456
   ```

3. **Resultado esperado**:
   - Acceso al dashboard
   - Información del usuario visible
   - Sidebar de navegación funcional

### Caso 3: Generar Pase Digital

1. **En el dashboard**: Hacer clic en "Generar Mi Pase"
2. **O ir directamente**: `http://localhost:3000/dashboard/pass`
3. **Hacer clic**: "Generar Mi Pase"

**Resultado esperado**:
- Pase generado con información del usuario
- Código QR visible
- Número de serie único
- Botones de descarga y compartir

### Caso 4: Escanear Código QR

1. **Ir a**: `http://localhost:3000/dashboard/scan`
2. **Copiar el código QR** del pase generado
3. **Pegarlo** en el campo "Código QR"
4. **Hacer clic**: "Validar QR"

**Resultado esperado**:
- Validación exitosa
- Información del usuario mostrada
- Botón "Registrar Asistencia" disponible

### Caso 5: Registrar Asistencia

1. **Después de validar QR**: Hacer clic en "Registrar Asistencia"

**Resultado esperado**:
- Mensaje de éxito
- Registro visible en historial
- Estadísticas actualizadas

### Caso 6: Ver Historial

1. **Ir a**: `http://localhost:3000/dashboard/history`

**Resultado esperado**:
- Lista de registros de asistencia
- Estadísticas generales
- Filtros y búsqueda funcionales

## 🔧 Pruebas de API (Opcional)

### Usando cURL o Postman

```bash
# 1. Registrar usuario
curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@itam.mx",
    "password": "Test123456",
    "displayName": "Usuario Test"
  }'

# 2. Obtener token (desde Firebase Auth)
# Usar el token en las siguientes requests

# 3. Generar pase
curl -X POST http://localhost:3001/api/passes/generate \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer TU_TOKEN_AQUI"

# 4. Obtener pase del usuario
curl -X GET http://localhost:3001/api/passes/my-pass \
  -H "Authorization: Bearer TU_TOKEN_AQUI"
```

## 🐛 Solución de Problemas Comunes

### Error: "Firebase Admin SDK not initialized"

**Solución**:
```bash
# Verificar variables de entorno
cd backend
cat .env

# Reiniciar servidor
npm run dev
```

### Error: "CORS policy"

**Solución**:
- Verificar que FRONTEND_URL en backend/.env sea `http://localhost:3000`
- Reiniciar backend

### Error: "Firebase config is invalid"

**Solución**:
```bash
# Verificar configuración frontend
cd web
cat .env.local

# Reiniciar frontend
npm run dev
```

### Error: "Permission denied" en Firestore

**Solución**:
```bash
# Si usas Firebase real, desplegar reglas
firebase deploy --only firestore:rules

# O cambiar reglas temporalmente a modo test
```

### Puertos ocupados

**Solución**:
```bash
# Matar procesos en puertos
npx kill-port 3000
npx kill-port 3001

# O cambiar puertos en .env
```

## 📊 Datos de Prueba

### Usuarios de Ejemplo

```json
{
  "estudiante": {
    "email": "estudiante@itam.mx",
    "password": "Test123456",
    "displayName": "Ana García",
    "studentId": "123456",
    "department": "Ciencias de la Computación",
    "role": "student"
  },
  "staff": {
    "email": "staff@itam.mx", 
    "password": "Test123456",
    "displayName": "Carlos López",
    "department": "DataLab",
    "role": "staff"
  },
  "admin": {
    "email": "admin@itam.mx",
    "password": "Test123456", 
    "displayName": "María Rodríguez",
    "role": "admin"
  }
}
```

## 🎯 Checklist de Pruebas

### Funcionalidades Básicas
- [ ] Página de inicio carga correctamente
- [ ] Registro de usuario funciona
- [ ] Inicio de sesión funciona
- [ ] Dashboard muestra información del usuario
- [ ] Navegación entre páginas funciona

### Gestión de Pases
- [ ] Generación de pase digital
- [ ] Vista previa del pase
- [ ] Código QR se genera correctamente
- [ ] Actualización de pase
- [ ] Descarga de pase (JSON)

### Sistema QR
- [ ] Validación de código QR
- [ ] Registro de asistencia
- [ ] Prevención de duplicados
- [ ] Historial de escaneos

### Seguridad
- [ ] Rutas protegidas requieren autenticación
- [ ] Tokens JWT funcionan correctamente
- [ ] Logout cierra sesión
- [ ] Datos sensibles no se exponen

### UI/UX
- [ ] Diseño responsive en móvil
- [ ] Mensajes de error claros
- [ ] Loading states funcionan
- [ ] Navegación intuitiva

## 🚀 Pruebas Avanzadas

### Performance
```bash
# Lighthouse audit
npx lighthouse http://localhost:3000 --view

# Bundle analyzer
cd web
npm run build
npx @next/bundle-analyzer
```

### Seguridad
```bash
# Audit de dependencias
npm audit

# Verificar headers de seguridad
curl -I http://localhost:3001/health
```

¡Con esta guía podrás probar completamente el sistema DataLab ITAM Wallet! 🎉
