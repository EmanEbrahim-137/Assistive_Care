import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/device/device_data_source.dart';
import '../../../../core/notifications/notification_service.dart';
import '../../data/models/vital_thresholds_model.dart';
import '../../data/repositories/monitoring_repository.dart';

part 'monitoring_event.dart';
part 'monitoring_state.dart';

class MonitoringBloc extends Bloc<MonitoringEvent, MonitoringState> {
  final MonitoringRepository _repository;
  final NotificationService _notificationService;
  StreamSubscription<WatchVitalsPacket>? _vitalsSub;

  MonitoringBloc({
    MonitoringRepository? repository,
    NotificationService? notificationService,
  })  : _repository = repository ?? MonitoringRepositoryImpl(),
        _notificationService =
            notificationService ?? LocalNotificationService(),
        super(const MonitoringInitial()) {
    on<MonitoringLoadData>(_onLoadData);
    on<MonitoringUpdateStatus>(_onUpdateStatus);
    on<MonitoringStartStream>(_onStartStream);
    on<MonitoringVitalsReceived>(_onVitalsReceived);
    on<MonitoringUpdateThresholds>(_onUpdateThresholds);
    on<MonitoringTriggerSos>(_onTriggerSos);
  }

  Future<void> _onLoadData(
    MonitoringLoadData event,
    Emitter<MonitoringState> emit,
  ) async {
    emit(const MonitoringLoading());
    try {
      final result = await _repository.fetchSnapshot();
      final packet = result.data.vitals;
      emit(MonitoringLoaded(
        heartRate: packet.heartRate,
        hrvMs: packet.hrvMs,
        gsrMicroSiemens: packet.gsrMicroSiemens,
        noiseDb: packet.noiseDb,
        bloodPressure: '120/80',
        oxygenLevel: 98,
        temperature: packet.skinTempCelsius,
        isMonitoring: true,
        thresholds: result.data.thresholds,
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(MonitoringError('تعذر تحميل بيانات المتابعة: $e'));
    }
  }

  Future<void> _onStartStream(
    MonitoringStartStream event,
    Emitter<MonitoringState> emit,
  ) async {
    await _vitalsSub?.cancel();
    _vitalsSub = _repository.vitalsStream.listen((packet) {
      if (!isClosed) {
        add(MonitoringVitalsReceived(packet));
      }
    });
  }

  Future<void> _onVitalsReceived(
    MonitoringVitalsReceived event,
    Emitter<MonitoringState> emit,
  ) async {
    if (state is MonitoringLoaded) {
      final current = state as MonitoringLoaded;
      if (!current.isMonitoring) return;
      final p = event.packet;
      emit(current.copyWith(
        heartRate: p.heartRate,
        hrvMs: p.hrvMs,
        gsrMicroSiemens: p.gsrMicroSiemens,
        noiseDb: p.noiseDb,
        temperature: p.skinTempCelsius,
        lastUpdated: p.timestamp,
      ));
    }
  }

  Future<void> _onUpdateStatus(
    MonitoringUpdateStatus event,
    Emitter<MonitoringState> emit,
  ) async {
    if (state is MonitoringLoaded) {
      final currentState = state as MonitoringLoaded;
      emit(currentState.copyWith(isMonitoring: event.isMonitoring));
    }
  }

  Future<void> _onUpdateThresholds(
    MonitoringUpdateThresholds event,
    Emitter<MonitoringState> emit,
  ) async {
    await _repository.updateThresholds(event.thresholds);
    if (state is MonitoringLoaded) {
      final current = state as MonitoringLoaded;
      emit(current.copyWith(thresholds: event.thresholds));
    }
  }

  Future<void> _onTriggerSos(
    MonitoringTriggerSos event,
    Emitter<MonitoringState> emit,
  ) async {
    await _repository.sendSos();
    await _notificationService.showLocalNotification(
      title: 'تم تفعيل نداء الطوارئ SOS',
      body: 'تم إرسال الموقع والمؤشرات الحالية لجهات الطوارئ.',
      severity: 'critical',
    );
    if (state is MonitoringLoaded) {
      final current = state as MonitoringLoaded;
      emit(current.copyWith(sosActive: !current.sosActive));
    }
  }

  @override
  Future<void> close() async {
    await _vitalsSub?.cancel();
    return super.close();
  }
}
