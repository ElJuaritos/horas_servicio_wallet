import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import '../models/user_enums.dart';
import '../models/attendance_model.dart';
import '../../core/constants/app_constants.dart';

/// Fuente de datos de Firebase
class FirebaseDatasource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final Uuid _uuid = const Uuid();

  // Referencias de colecciones
  CollectionReference get _usersCollection => 
      _firestore.collection(AppConstants.usersCollection);
  
  CollectionReference get _attendanceCollection => 
      _firestore.collection(AppConstants.attendanceCollection);

  /// Usuario actual autenticado
  User? get currentUser => _auth.currentUser;

  /// Stream del estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // AUTENTICACIÓN

  /// Registro con email y contraseña
  Future<UserCredential> registerWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
    String? phoneNumber,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Actualizar perfil si se proporciona displayName
      if (displayName != null && credential.user != null) {
        await credential.user!.updateDisplayName(displayName);
      }

      // Crear documento de usuario en Firestore
      if (credential.user != null) {
        await _createUserDocument(
          credential.user!,
          displayName: displayName,
          phoneNumber: phoneNumber,
        );
      }

      return credential;
    } catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Inicio de sesión con email y contraseña
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Inicio de sesión con Google
  Future<UserCredential> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw Exception('Inicio de sesión con Google cancelado');
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);

      // Crear o actualizar documento de usuario
      if (userCredential.user != null) {
        await _createUserDocument(userCredential.user!);
      }

      return userCredential;
    } catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Cerrar sesión
  Future<void> signOut() async {
    try {
      await Future.wait([
        _auth.signOut(),
        _googleSignIn.signOut(),
      ]);
    } catch (e) {
      throw Exception('Error al cerrar sesión: $e');
    }
  }

  /// Enviar email de recuperación de contraseña
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw _handleAuthException(e);
    }
  }

  // GESTIÓN DE USUARIOS

  /// Obtener datos del usuario actual
  Future<UserModel?> getCurrentUserData() async {
    try {
      final user = currentUser;
      if (user == null) return null;

      final doc = await _usersCollection.doc(user.uid).get();
      if (!doc.exists) return null;

      return UserModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Error al obtener datos del usuario: $e');
    }
  }

  /// Actualizar datos del usuario
  Future<void> updateUserData(UserModel user) async {
    try {
      await _usersCollection.doc(user.id).update(user.toFirestore());
    } catch (e) {
      throw Exception('Error al actualizar usuario: $e');
    }
  }

  /// Generar QR único para el usuario
  Future<String> generateUserQR(String userId) async {
    try {
      final qrCode = '${AppConstants.qrPrefix}${_uuid.v4()}';
      
      await _usersCollection.doc(userId).update({
        'qrCode': qrCode,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return qrCode;
    } catch (e) {
      throw Exception('Error al generar QR: $e');
    }
  }

  // ASISTENCIA

  /// Registrar asistencia
  Future<void> recordAttendance({
    required String userId,
    required String location,
    AttendanceType type = AttendanceType.checkin,
    String? notes,
  }) async {
    try {
      final user = await getCurrentUserData();
      if (user == null) throw Exception('Usuario no encontrado');

      final attendance = AttendanceModel(
        id: _uuid.v4(),
        userId: userId,
        userEmail: user.email,
        userName: user.displayName,
        timestamp: DateTime.now(),
        location: location,
        notes: notes,
        type: type,
      );

      // Guardar registro de asistencia
      await _attendanceCollection.add(attendance.toFirestore());

      // Actualizar contador de asistencia del usuario
      await _usersCollection.doc(userId).update({
        'attendanceCount': FieldValue.increment(1),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Error al registrar asistencia: $e');
    }
  }

  /// Obtener historial de asistencia del usuario
  Future<List<AttendanceModel>> getUserAttendanceHistory(String userId) async {
    try {
      final query = await _attendanceCollection
          .where('userId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .limit(50)
          .get();

      return query.docs
          .map((doc) => AttendanceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener historial: $e');
    }
  }

  /// Obtener asistencia de hoy del usuario
  Future<List<AttendanceModel>> getTodayAttendance(String userId) async {
    try {
      final today = DateTime.now();
      final startOfDay = DateTime(today.year, today.month, today.day);
      final endOfDay = startOfDay.add(const Duration(days: 1));

      final query = await _attendanceCollection
          .where('userId', isEqualTo: userId)
          .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
          .where('timestamp', isLessThan: Timestamp.fromDate(endOfDay))
          .orderBy('timestamp', descending: true)
          .get();

      return query.docs
          .map((doc) => AttendanceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener asistencia de hoy: $e');
    }
  }

  // MÉTODOS PRIVADOS

  /// Crear documento de usuario en Firestore
  Future<void> _createUserDocument(
    User user, {
    String? displayName,
    String? phoneNumber,
  }) async {
    final userDoc = _usersCollection.doc(user.uid);
    final docSnapshot = await userDoc.get();

    if (!docSnapshot.exists) {
      final userModel = UserModel(
        id: user.uid,
        email: user.email ?? '',
        displayName: displayName ?? user.displayName,
        phoneNumber: phoneNumber ?? user.phoneNumber,
        photoURL: user.photoURL,
        uid: user.uid,
        role: UserRole.member, // Por defecto todos son miembros
        status: UserStatus.active, // Por defecto activos
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await userDoc.set(userModel.toFirestore());
    }
  }

  /// Crear registro de asistencia cuando se escanea un QR
  Future<AttendanceModel> createAttendanceRecord({
    required String userId,
    String? location,
    String? notes,
    AttendanceType type = AttendanceType.scan,
  }) async {
    try {
      // Obtener información del usuario
      final userDoc = await _usersCollection.doc(userId).get();
      if (!userDoc.exists) {
        throw Exception('Usuario no encontrado');
      }
      
      final userData = userDoc.data() as Map<String, dynamic>;
      
      // Crear el registro de asistencia
      final attendanceModel = AttendanceModel(
        id: _uuid.v4(),
        userId: userId,
        userEmail: userData['email'] ?? '',
        userName: userData['displayName'],
        timestamp: DateTime.now(),
        location: location ?? 'DataLab ITAM',
        notes: notes,
        type: type,
      );
      
      // Guardar en Firestore
      await _attendanceCollection
          .doc(attendanceModel.id)
          .set(attendanceModel.toFirestore());
      
      return attendanceModel;
    } catch (e) {
      throw Exception('Error al crear registro de asistencia: $e');
    }
  }

  /// Obtener registros de asistencia de un usuario
  Future<List<AttendanceModel>> getUserAttendanceRecords(String userId) async {
    try {
      final querySnapshot = await _attendanceCollection
          .where('userId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .get();
      
      return querySnapshot.docs
          .map((doc) => AttendanceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener registros de asistencia: $e');
    }
  }

  /// Obtener todos los registros de asistencia (para administradores)
  Future<List<AttendanceModel>> getAllAttendanceRecords() async {
    try {
      final querySnapshot = await _attendanceCollection
          .orderBy('timestamp', descending: true)
          .get();
      
      return querySnapshot.docs
          .map((doc) => AttendanceModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Error al obtener todos los registros: $e');
    }
  }

  /// Manejar excepciones de autenticación
  Exception _handleAuthException(dynamic e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'user-not-found':
          return Exception('No se encontró una cuenta con este email');
        case 'wrong-password':
          return Exception('Contraseña incorrecta');
        case 'email-already-in-use':
          return Exception('Ya existe una cuenta con este email');
        case 'weak-password':
          return Exception('La contraseña es muy débil');
        case 'invalid-email':
          return Exception('Email inválido');
        case 'user-disabled':
          return Exception('Esta cuenta ha sido deshabilitada');
        case 'too-many-requests':
          return Exception('Demasiados intentos. Intenta más tarde');
        default:
          return Exception('Error de autenticación: ${e.message}');
      }
    }
    return Exception('Error inesperado: $e');
  }
}
