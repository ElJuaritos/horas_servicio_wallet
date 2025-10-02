import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/datasources/firebase_datasource.dart';

// EVENTS
abstract class QrEvent extends Equatable {
  const QrEvent();

  @override
  List<Object?> get props => [];
}

class QrGenerateRequested extends QrEvent {
  final String userId;

  const QrGenerateRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}

class QrRefreshRequested extends QrEvent {
  final String userId;

  const QrRefreshRequested({required this.userId});

  @override
  List<Object> get props => [userId];
}

// STATES
abstract class QrState extends Equatable {
  const QrState();

  @override
  List<Object?> get props => [];
}

class QrInitial extends QrState {}

class QrLoading extends QrState {}

class QrGenerated extends QrState {
  final String qrCode;

  const QrGenerated({required this.qrCode});

  @override
  List<Object> get props => [qrCode];
}

class QrError extends QrState {
  final String message;

  const QrError({required this.message});

  @override
  List<Object> get props => [message];
}

// BLOC
class QrBloc extends Bloc<QrEvent, QrState> {
  final FirebaseDatasource _datasource;

  QrBloc({required FirebaseDatasource datasource})
      : _datasource = datasource,
        super(QrInitial()) {
    
    on<QrGenerateRequested>(_onGenerateRequested);
    on<QrRefreshRequested>(_onRefreshRequested);
  }

  Future<void> _onGenerateRequested(
    QrGenerateRequested event,
    Emitter<QrState> emit,
  ) async {
    emit(QrLoading());
    
    try {
      final qrCode = await _datasource.generateUserQR(event.userId);
      emit(QrGenerated(qrCode: qrCode));
    } catch (e) {
      emit(QrError(message: e.toString()));
    }
  }

  Future<void> _onRefreshRequested(
    QrRefreshRequested event,
    Emitter<QrState> emit,
  ) async {
    emit(QrLoading());
    
    try {
      final qrCode = await _datasource.generateUserQR(event.userId);
      emit(QrGenerated(qrCode: qrCode));
    } catch (e) {
      emit(QrError(message: e.toString()));
    }
  }
}
