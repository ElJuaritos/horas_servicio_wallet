import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/user_model.dart';
import '../../data/datasources/firebase_datasource.dart';
import '../bloc/qr/qr_bloc.dart';

/// Tarjeta de asistencia similar al ejemplo mostrado
class AttendanceCard extends StatefulWidget {
  final UserModel? user;
  final VoidCallback? onAddToWallet;

  const AttendanceCard({
    super.key,
    this.user,
    this.onAddToWallet,
  });

  @override
  State<AttendanceCard> createState() => _AttendanceCardState();
}

class _AttendanceCardState extends State<AttendanceCard> {
  final FirebaseDatasource _datasource = FirebaseDatasource();

  @override
  void initState() {
    super.initState();
    _generateQRIfNeeded();
  }

  /// Obtiene el conteo de asistencias del usuario
  Future<int> _getAttendanceCount() async {
    if (widget.user?.id == null) return 0;
    
    try {
      final records = await _datasource.getUserAttendanceRecords(widget.user!.id);
      return records.length;
    } catch (e) {
      return 0;
    }
  }

  void _generateQRIfNeeded() {
    if (widget.user != null && !widget.user!.hasValidQR) {
      // Generar QR automáticamente si no existe
      Future.microtask(() {
        if (mounted) {
          context.read<QrBloc>().add(
            QrGenerateRequested(userId: widget.user!.id),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          decoration: const BoxDecoration(
            gradient: AppTheme.cardGradient,
          ),
          child: Column(
            children: [
              // Header de la tarjeta
              _buildCardHeader(),
              
              // Contenido principal
              _buildCardContent(),
              
              // Footer con QR
              _buildCardFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo/Icono
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.school,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
          
          // Título principal
          Text(
            AppConstants.cardTitle,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          
          // Icono de configuración
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.more_vert,
              color: Colors.white,
              size: 20.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardContent() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          // Iconos de banderas (similar al ejemplo)
          _buildFlagsRow(),
          
          SizedBox(height: 24.h),
          
          // Información del usuario y puntos
          _buildUserInfo(),
          
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildFlagsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(8, (index) {
        // Usar FutureBuilder para obtener el conteo dinámico
        return FutureBuilder<int>(
          future: _getAttendanceCount(),
          builder: (context, snapshot) {
            final attendanceCount = snapshot.data ?? 0;
            final isActive = index < attendanceCount % 8;
        return Container(
          width: 32.w,
          height: 40.h,
          decoration: BoxDecoration(
            color: isActive 
                ? Colors.white.withOpacity(0.9)
                : Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Icon(
            Icons.flag,
            color: isActive 
                ? AppTheme.primaryColor
                : Colors.white.withOpacity(0.6),
            size: 20.sp,
          ),
        );
          },
        );
      }),
    );
  }

  Widget _buildUserInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Información del usuario
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.user?.displayNameOrEmail ?? 'Usuario',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              widget.user?.email ?? '',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        
              // Contador de asistencias dinámico
            FutureBuilder<int>(
              future: _getAttendanceCount(),
              builder: (context, snapshot) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'ASISTENCIAS',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${snapshot.data ?? 0}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              },
            ),
      ],
    );
  }

  Widget _buildCardFooter() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          // Código QR con BLoC
          BlocBuilder<QrBloc, QrState>(
            builder: (context, state) {
              if (state is QrGenerated || widget.user?.hasValidQR == true) {
                final qrCode = state is QrGenerated ? state.qrCode : widget.user!.qrCode!;
                return Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: Colors.grey.shade200,
                      width: 1,
                    ),
                  ),
                  child: QrImageView(
                    data: qrCode,
                    version: QrVersions.auto,
                    size: 120.w,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                );
              } else if (state is QrLoading) {
                return Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: Colors.grey.shade200,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 24.w,
                        height: 24.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppTheme.primaryColor,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Generando\nCódigo QR',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              } else if (state is QrError) {
                return Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: Colors.red.shade200,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Colors.red.shade400,
                        size: 24.sp,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Error al\ngenerar QR',
                        style: TextStyle(
                          color: Colors.red.shade500,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              } else {
                return Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: Colors.grey.shade200,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.qr_code,
                        color: Colors.grey.shade400,
                        size: 40.sp,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Código QR\nno disponible',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }
            },
          ),
          
          SizedBox(height: 12.h),
          
          BlocBuilder<QrBloc, QrState>(
            builder: (context, state) {
              if (state is QrGenerated || widget.user?.hasValidQR == true) {
                return Text(
                  'Escanea este código para registrar tu asistencia',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12.sp,
                  ),
                  textAlign: TextAlign.center,
                );
              } else if (state is QrError) {
                return Text(
                  'Error: ${state.message}',
                  style: TextStyle(
                    color: AppTheme.errorColor,
                    fontSize: 12.sp,
                  ),
                  textAlign: TextAlign.center,
                );
              } else {
                return Text(
                  'Tu código QR se generará automáticamente',
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12.sp,
                  ),
                  textAlign: TextAlign.center,
                );
              }
            },
          ),
          
          SizedBox(height: 16.h),
          
          // Powered by
          Text(
            'Powered by DataLab ITAM',
            style: TextStyle(
              color: AppTheme.textLight,
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
