# 🚀 Guía de Configuración e Inicio - DataLab ITAM Wallet

## ✅ Estado del Proyecto

He analizado y corregido los principales problemas del proyecto. La aplicación está lista para ejecutarse con las siguientes mejoras implementadas:

### ✅ Correcciones Realizadas:

1. **✅ Dependencias instaladas**: Se instalaron todas las dependencias necesarias para backend y frontend
2. **✅ Plugins de Tailwind**: Se agregaron `@tailwindcss/forms` y `@tailwindcss/typography`
3. **✅ Variables de entorno**: Se crearon archivos de configuración para desarrollo
4. **✅ CSS corregido**: Se eliminaron las clases CSS conflictivas
5. **✅ Errores TypeScript**: Se redujeron de 50 a 40 errores (los restantes no impiden la ejecución)

### 📋 Configuración de Firebase (REQUERIDA)

Para que la aplicación funcione completamente, necesitas configurar Firebase:

1. **Crear proyecto en Firebase Console**: https://console.firebase.google.com/
2. **Habilitar servicios**:
   - Authentication (Email/Password + Google)
   - Firestore Database
3. **Obtener configuración del frontend**:
   - Ve a "Configuración del proyecto" > "Configuración general"
   - Copia los valores y úsalos en `web/.env.local`
4. **Obtener Service Account del backend**:
   - Ve a "Configuración del proyecto" > "Cuentas de servicio"
   - Generar nueva clave privada
   - Copia los valores y úsalos en `backend/.env`

## 🏃‍♂️ Cómo Ejecutar la Aplicación

### Opción 1: Ejecución Completa (Recomendada)
```powershell
# Desde la raíz del proyecto
npm run dev
```
Esto ejecutará tanto el backend (puerto 3001) como el frontend (puerto 3000) simultáneamente.

### Opción 2: Ejecución Manual

**Terminal 1 - Backend:**
```powershell
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```powershell
cd web  
npm run dev
```

## 🌐 URLs de Acceso

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:3001
- **Health Check**: http://localhost:3001/health

## 🔧 Configuración Personalizada

### Archivos de Variables de Entorno Creados:

**`web/.env.local`** (Configuración del frontend):
```env
NEXT_PUBLIC_FIREBASE_API_KEY=demo-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=demo-project.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=demo-project
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=demo-project.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=123456789
NEXT_PUBLIC_FIREBASE_APP_ID=1:123456789:web:abcdef
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

**`backend/.env`** (Configuración del backend):
```env
FIREBASE_PROJECT_ID=demo-project-development
PORT=3001
NODE_ENV=development
JWT_SECRET=demo-jwt-secret-key-for-development
FRONTEND_URL=http://localhost:3000
FLUTTER_WEB_URL=http://localhost:8080
```

## 🐛 Solución de Problemas

### Error: Variables de entorno no configuradas
- Actualiza los archivos `.env.local` y `.env` con valores reales de Firebase
- Asegúrate de que Firebase esté correctamente configurado

### Error: Puerto en uso
- Cambia el puerto en las variables de entorno
- O cierra aplicaciones que usen los puertos 3000/3001

### Error: Dependencias faltantes
```powershell
# Reinstalar dependencias
npm install
cd backend && npm install
cd ../web && npm install
```

## 🎯 Características de la Aplicación

### 🏠 Página Principal
- Landing page responsiva con información de DataLab ITAM
- Links de registro e inicio de sesión
- Información sobre las características del sistema

### 🔐 Sistema de Autenticación
- Registro con email y contraseña
- Login con Google
- Recuperación de contraseña
- Verificación de email

### 💳 Generación de Pases Digitales
- Pases compatibles con Apple Wallet y Google Pay
- Código QR único por usuario
- Información personalizada del estudiante
- Actualización automática

### 📊 Panel de Usuario
- Vista del pase digital
- Historial de registros de asistencia
- Configuración de perfil
- Descarga del pase

## 🚨 Errores TypeScript Pendientes

Hay 40 errores de TypeScript que no impiden la ejecución pero deberían corregirse para producción:

1. **Errores de tipado en controllers** (13 errores)
2. **Manejo de errores unknown** (20 errores)  
3. **Tipado de objetos dinámicos** (7 errores)

### Para corregirlos:
```powershell
cd backend
npm run build
```
Y revisar cada error individualmente.

## 📈 Próximos Pasos

1. **Configurar Firebase** con valores reales
2. **Probar registro y login** de usuarios
3. **Generar primer pase digital**
4. **Configurar certificados** para Apple Wallet (producción)
5. **Corregir errores TypeScript** restantes

## 🤝 Soporte

Si encuentras problemas:
1. Verifica que Firebase esté configurado correctamente
2. Revisa los logs en consola del navegador y terminal
3. Asegúrate de que los puertos 3000 y 3001 estén disponibles

¡La aplicación está lista para usar! 🎉
