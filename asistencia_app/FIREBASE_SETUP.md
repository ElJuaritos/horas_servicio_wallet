# 🔥 Configuración de Firebase

## 📋 Pasos para Obtener las Credenciales

### 1. Ve a Firebase Console
- Abre https://console.firebase.google.com/
- Selecciona tu proyecto "horas-datalab"

### 2. Configurar la App Web
- Ve a "Configuración del proyecto" (ícono de engranaje)
- En la pestaña "General", baja hasta "Tus apps"
- Si no tienes una app web, haz clic en "Agregar app" → Web
- Si ya tienes una, haz clic en el ícono de configuración

### 3. Copiar las Credenciales
Busca el objeto de configuración que se ve así:

```javascript
const firebaseConfig = {
  apiKey: "AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
  authDomain: "horas-datalab.firebaseapp.com",
  projectId: "horas-datalab",
  storageBucket: "horas-datalab.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdef123456789"
};
```

### 4. Reemplazar en firebase_options.dart
Abre `lib/firebase_options.dart` y reemplaza estos valores:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'TU_API_KEY_AQUI',           // ← Reemplaza
  appId: 'TU_APP_ID_AQUI',             // ← Reemplaza  
  messagingSenderId: 'TU_SENDER_ID',   // ← Reemplaza
  projectId: 'horas-datalab',          // ← Ya está correcto
  authDomain: 'horas-datalab.firebaseapp.com',
  storageBucket: 'horas-datalab.appspot.com',
);
```

### 5. Habilitar Authentication
- En Firebase Console, ve a "Authentication"
- En la pestaña "Sign-in method"
- Habilita "Email/Password"
- Habilita "Google" (opcional)

### 6. Configurar Firestore
- Ve a "Firestore Database"
- Si no existe, créala en modo "producción"
- Ve a "Reglas" y reemplaza con:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 🚀 Una vez configurado:

```bash
flutter run -d chrome
```

¡Y ya debería funcionar correctamente con Firebase!
