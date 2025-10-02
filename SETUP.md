# Guía de Configuración - DataLab ITAM Wallet

Esta guía te ayudará a configurar el proyecto completo paso a paso.

## 📋 Prerrequisitos

Antes de comenzar, asegúrate de tener instalado:

- **Node.js 18+** - [Descargar aquí](https://nodejs.org/)
- **npm 8+** (incluido con Node.js)
- **Git** - [Descargar aquí](https://git-scm.com/)
- **Cuenta de Firebase** - [Crear cuenta](https://firebase.google.com/)
- **Editor de código** (recomendado: VS Code)

## 🚀 Configuración Inicial

### 1. Clonar el Repositorio

```bash
git clone https://github.com/datalab-itam/wallet-pass-service.git
cd horas_servicio_wallet
```

### 2. Instalar Dependencias

```bash
# Instalar dependencias del proyecto principal
npm install

# Esto automáticamente instalará las dependencias de backend y frontend
```

## 🔥 Configuración de Firebase

### 1. Crear Proyecto en Firebase

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Haz clic en "Crear un proyecto"
3. Nombra tu proyecto (ej: `datalab-itam-wallet`)
4. Habilita Google Analytics (opcional)
5. Crea el proyecto

### 2. Configurar Authentication

1. En Firebase Console, ve a **Authentication**
2. Haz clic en **Comenzar**
3. Ve a la pestaña **Sign-in method**
4. Habilita los siguientes proveedores:
   - **Correo electrónico/contraseña**
   - **Google** (opcional pero recomendado)

### 3. Configurar Firestore

1. Ve a **Firestore Database**
2. Haz clic en **Crear base de datos**
3. Selecciona **Comenzar en modo de prueba**
4. Elige una ubicación cercana (ej: `us-central1`)

### 4. Obtener Credenciales Web

1. Ve a **Configuración del proyecto** (ícono de engranaje)
2. En la pestaña **General**, baja hasta **Tus apps**
3. Haz clic en **Agregar app** → **Web**
4. Registra la app con un nombre (ej: `DataLab Wallet Web`)
5. **Guarda las credenciales** que aparecen

### 5. Generar Service Account Key

1. Ve a **Configuración del proyecto** → **Cuentas de servicio**
2. Haz clic en **Generar nueva clave privada**
3. Descarga el archivo JSON
4. **¡IMPORTANTE!** No subas este archivo a Git

## ⚙️ Configuración de Variables de Entorno

### Backend (.env)

Crea el archivo `backend/.env` basado en `backend/.env.example`:

```bash
cd backend
cp .env.example .env
```

Edita `backend/.env` con tus credenciales:

```env
PORT=3001
NODE_ENV=development
FRONTEND_URL=http://localhost:3000
JWT_SECRET=tu-clave-secreta-muy-segura-aqui

# Firebase Admin SDK (del archivo JSON descargado)
FIREBASE_ADMIN_PROJECT_ID=tu-project-id
FIREBASE_ADMIN_CLIENT_EMAIL=firebase-adminsdk-xxxxx@tu-project-id.iam.gserviceaccount.com
FIREBASE_ADMIN_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nTU_CLAVE_PRIVADA_AQUI\n-----END PRIVATE KEY-----\n"
```

### Frontend (.env.local)

Crea el archivo `web/.env.local` basado en `web/.env.local.example`:

```bash
cd ../web
cp .env.local.example .env.local
```

Edita `web/.env.local` con las credenciales web de Firebase:

```env
# Firebase Web Config (de la configuración web de Firebase)
NEXT_PUBLIC_FIREBASE_API_KEY=tu-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=tu-project-id.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=tu-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=tu-project-id.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=123456789
NEXT_PUBLIC_FIREBASE_APP_ID=1:123456789:web:abcdef123456

# API Backend
NEXT_PUBLIC_API_URL=http://localhost:3001/api
```

## 🔧 Configuración de Firestore

### 1. Desplegar Reglas de Seguridad

```bash
# Desde la raíz del proyecto
firebase login
firebase use --add  # Selecciona tu proyecto
firebase deploy --only firestore:rules
firebase deploy --only firestore:indexes
```

### 2. Configurar Colecciones Iniciales (Opcional)

Puedes crear algunas colecciones de prueba en Firestore Console:

- `users` - Para perfiles de usuario
- `passes` - Para pases digitales
- `attendance` - Para registros de asistencia

## 🚀 Ejecutar el Proyecto

### Opción 1: Desarrollo Completo

```bash
# Desde la raíz del proyecto
npm run dev
```

Esto iniciará:
- Backend en `http://localhost:3001`
- Frontend en `http://localhost:3000`

### Opción 2: Servicios Individuales

```bash
# Solo backend
npm run dev:backend

# Solo frontend (en otra terminal)
npm run dev:frontend
```

### Opción 3: Con Docker

```bash
# Construir e iniciar con Docker
npm run docker:build
npm run docker:up

# Ver logs
npm run docker:logs

# Detener
npm run docker:down
```

## 🧪 Verificar la Instalación

### 1. Verificar Backend

Abre `http://localhost:3001/health` en tu navegador. Deberías ver:

```json
{
  "status": "OK",
  "message": "Wallet Pass Service is running",
  "timestamp": "2024-01-01T00:00:00.000Z",
  "version": "1.0.0"
}
```

### 2. Verificar Frontend

Abre `http://localhost:3000` en tu navegador. Deberías ver la página de inicio del proyecto.

### 3. Probar Registro de Usuario

1. Ve a `http://localhost:3000/auth/register`
2. Registra un usuario de prueba
3. Verifica que aparezca en Firebase Console → Authentication

## 🔍 Solución de Problemas Comunes

### Error: "Firebase Admin SDK not initialized"

**Causa:** Variables de entorno de Firebase mal configuradas.

**Solución:**
1. Verifica que el archivo `.env` del backend tenga las credenciales correctas
2. Asegúrate de que la clave privada esté en formato correcto (con `\n`)
3. Reinicia el servidor backend

### Error: "Firebase config is invalid"

**Causa:** Configuración web de Firebase incorrecta.

**Solución:**
1. Verifica las variables en `web/.env.local`
2. Asegúrate de que el proyecto de Firebase esté activo
3. Reinicia el servidor frontend

### Error: "Permission denied" en Firestore

**Causa:** Reglas de Firestore no desplegadas o incorrectas.

**Solución:**
```bash
firebase deploy --only firestore:rules
```

### Puerto ya en uso

**Causa:** Los puertos 3000 o 3001 están ocupados.

**Solución:**
```bash
# Cambiar puertos en los archivos .env
# O matar procesos existentes
npx kill-port 3000
npx kill-port 3001
```

## 📱 Configuración Adicional

### Apple Wallet (Opcional)

Para generar pases de Apple Wallet necesitas:

1. **Cuenta de desarrollador de Apple** ($99/año)
2. **Certificado Pass Type ID**
3. **Configurar variables adicionales:**

```env
# En backend/.env
APPLE_TEAM_ID=tu-team-id
APPLE_PASS_TYPE_ID=pass.com.datalab.itam.wallet
```

### Google Pay (Opcional)

Para Google Pay necesitas:

1. **Cuenta de Google Pay API**
2. **Configurar Issuer ID:**

```env
# En backend/.env
GOOGLE_PAY_ISSUER_ID=tu-issuer-id
```

## 🚀 Despliegue en Producción

### Frontend (Vercel)

```bash
# Instalar Vercel CLI
npm i -g vercel

# Desde la carpeta web/
cd web
vercel --prod
```

### Backend (Railway)

```bash
# Instalar Railway CLI
npm i -g @railway/cli

# Desde la carpeta backend/
cd backend
railway login
railway up
```

### Base de Datos (Firebase)

```bash
# Cambiar a modo producción en Firestore
firebase deploy --only firestore:rules --project tu-project-id
```

## 📞 Soporte

Si tienes problemas:

1. **Revisa los logs** en la consola del navegador y terminal
2. **Verifica la configuración** de Firebase Console
3. **Consulta la documentación** en los README de cada carpeta
4. **Abre un issue** en el repositorio de GitHub

## ✅ Lista de Verificación

- [ ] Node.js 18+ instalado
- [ ] Proyecto Firebase creado
- [ ] Authentication habilitado
- [ ] Firestore configurado
- [ ] Variables de entorno configuradas
- [ ] Reglas de Firestore desplegadas
- [ ] Backend ejecutándose en puerto 3001
- [ ] Frontend ejecutándose en puerto 3000
- [ ] Registro de usuario funcionando
- [ ] Conexión a Firestore exitosa

¡Listo! Tu proyecto DataLab ITAM Wallet debería estar funcionando correctamente.
