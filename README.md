# Wallet Pass Service - Sistema de Pases Digitales

## 🎯 Objetivo
Desarrollar un servicio backend y frontend que permita a los usuarios de DataLab ITAM generar pases digitales (Apple Wallet/Google Pay) con códigos QR únicos para el registro de asistencia, sin necesidad de instalar una aplicación móvil.

## 🔑 Autenticación con Firebase
- **Firebase Authentication** como proveedor de identidad
- **Opciones de inicio de sesión**:
  - Correo electrónico y contraseña
  - Inicio de sesión con Google
- **Firebase Admin SDK** para la gestión segura de usuarios
- **Firestore** para almacenar perfiles de usuario y metadatos de pases

## 🚀 Características Principales

### 1. Autenticación y Gestión de Usuarios
- Registro e inicio de sesión con Firebase Auth
- Flujos de autenticación con Google
- Recuperación de contraseña
- Gestión de sesiones con JWT

### 2. Generación de Pases Digitales
- Creación de pases compatibles con Apple Wallet y Google Pay
- Código QR único por usuario
- Personalización con la identidad de DataLab ITAM
- Actualización automática de la información en el pase

### 3. API RESTful Segura
- Autenticación JWT
- Endpoints:
  - Generar/actualizar pases
  - Validar códigos QR
  - Obtener historial de registros
  - Gestionar perfil de usuario

### 4. Panel Web de Usuario
- Autoservicio para gestión de pases
- Vista previa del pase digital
- Historial de registros
- Configuración de perfil

## 🛠️ Stack Tecnológico

### Backend
- **Node.js** con **Express.js**
- **TypeScript** para tipado estático
- **Firebase Admin SDK** para autenticación
- **Firestore** para base de datos
- **@walletpass/walletpass** para generación de pases

### Frontend Web
- **Next.js** con **React**
- **Firebase Web SDK** para autenticación
- **Tailwind CSS** para estilos
- **React Query** para manejo de estado
- **Zod** para validación de formularios

## 📂 Estructura del Proyecto

```
wallet-pass-service/
├── backend/                 # Servidor Node.js
│   ├── src/
│   │   ├── config/         # Configuraciones
│   │   ├── controllers/    # Controladores de la API
│   │   ├── models/         # Modelos de datos
│   │   ├── routes/         # Rutas de la API
│   │   ├── services/       # Lógica de negocio
│   │   ├── middlewares/    # Middlewares
│   │   └── firebase/       # Configuración de Firebase
│   ├── tests/              # Pruebas
│   ├── package.json
│   └── tsconfig.json
├── web/                    # Aplicación web Next.js
│   ├── public/             # Archivos estáticos
│   ├── src/
│   │   ├── components/     # Componentes reutilizables
│   │   ├── pages/          # Páginas de Next.js
│   │   ├── context/        # Contextos de autenticación
│   │   ├── services/       # Servicios de Firebase
│   │   └── styles/         # Estilos globales
│   ├── package.json
│   └── next.config.js
└── README.md
```

## 🔐 Configuración de Firebase

1. **Habilitar en Firebase Console**:
   - Autenticación con correo/contraseña
   - Proveedor de Google
   - Firestore en modo de producción

2. **Variables de Entorno**:
```env
# Frontend (.env.local)
NEXT_PUBLIC_FIREBASE_API_KEY=your_api_key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your-app.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=your-bucket.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=your-sender-id
NEXT_PUBLIC_FIREBASE_APP_ID=your-app-id

# Backend (.env)
FIREBASE_ADMIN_PROJECT_ID=your-project-id
FIREBASE_ADMIN_CLIENT_EMAIL=your-client-email
FIREBASE_ADMIN_PRIVATE_KEY="your-private-key"
PORT=3001
JWT_SECRET=your-jwt-secret
```

## 🚀 Instalación y Desarrollo

### Requisitos Previos
- Node.js 18+
- npm o yarn
- Cuenta de Firebase
- Cuenta de desarrollador de Apple (para pases de Apple Wallet)

### Instalación
```bash
# Clonar repositorio
git clone [repo-url]
cd horas_servicio_wallet

# Instalar dependencias del backend
cd backend
npm install

# Instalar dependencias del frontend
cd ../web
npm install
```

### Desarrollo
```bash
# Iniciar backend (puerto 3001)
cd backend
npm run dev

# En otra terminal, iniciar frontend (puerto 3000)
cd web
npm run dev
```

## 📝 Roadmap

### ✅ Fase 1: Configuración Inicial
- [x] Configurar estructura del proyecto
- [ ] Configurar proyecto Firebase
- [ ] Implementar autenticación con Firebase Auth
- [ ] Configurar Firestore

### 🔄 Fase 2: Desarrollo Backend
- [ ] Implementar generación de pases
- [ ] Crear endpoints de la API
- [ ] Integrar con Firebase Admin SDK
- [ ] Implementar validación de códigos QR

### 🔄 Fase 3: Desarrollo Frontend
- [ ] Crear flujos de autenticación
- [ ] Desarrollar panel de usuario
- [ ] Implementar generación de pases
- [ ] Añadir historial de registros

### 🔄 Fase 4: Pruebas y Despliegue
- [ ] Pruebas unitarias y de integración
- [ ] Configurar CI/CD
- [ ] Desplegar en Vercel/Railway
- [ ] Documentación completa

## 🤝 Contribución
1. Fork del proyecto
2. Crear rama feature (`git checkout -b feature/AmazingFeature`)
3. Commit cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abrir Pull Request

## 📄 Licencia
Este proyecto está bajo la Licencia MIT.

## 👥 Equipo
Desarrollado para DataLab ITAM
