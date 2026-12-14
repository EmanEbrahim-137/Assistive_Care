import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'alerts_event.dart';
part 'alerts_state.dart';

class AlertsBloc extends Bloc<AlertsEvent, AlertsState> {
  AlertsBloc() : super(AlertsInitial()) {
    on<AlertsLoadData>(_onLoadData);
    on<AlertsDismiss>(_onDismiss);
    on<AlertsMarkAsRead>(_onMarkAsRead);
  }

  Future<void> _onLoadData(
    AlertsLoadData event,
    Emitter<AlertsState> emit,
  ) async {
    emit(AlertsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AlertsLoaded(
      alerts: [
        Alert(
          id: '1',
          title: 'توتر عالٍ — ضوضاء',
          message:
              'ضوضاء 78 dB مع ارتفاع التعرق العصبي GSR. السبب المتوقع: ضوضاء عالية.',
          time: 'منذ ٤ دقائق',
          type: 'warning',
          isRead: false,
        ),
        Alert(
          id: '2',
          title: 'خروج من المنطقة الآمنة',
          message: 'أحمد خرج من منطقة «المدرسة» الساعة 2:30 م.',
          time: 'منذ ٥ دقائق',
          type: 'critical',
          isRead: false,
        ),
        Alert(
          id: '3',
          title: 'ارتفاع معدل ضربات القلب',
          message: '115 نبضة/د أثناء الراحة لمدة 10 دقائق.',
          time: 'منذ ٢٥ دقيقة',
          type: 'warning',
          isRead: false,
        ),
        Alert(
          id: '4',
          title: 'حركة متكررة ملحوظة',
          message: 'رصد مستشعر IMU نمط حركة متكررة قبل وقت الفسحة.',
          time: 'منذ ساعة',
          type: 'warning',
          isRead: true,
        ),
        Alert(
          id: '5',
          title: 'انخفاض تقلب النبض HRV',
          message: 'وصل HRV إلى 38 ms مع إشارة مبكرة لانزعاج حسي.',
          time: 'منذ ساعتين',
          type: 'warning',
          isRead: true,
        ),
        Alert(
          id: '6',
          title: 'ضغط كارت تواصل «دوشة»',
          message: 'أحمد استخدم كارت التواصل «دوشة» من شاشة الساعة.',
          time: 'منذ ٣ ساعات',
          type: 'info',
          isRead: true,
        ),
        Alert(
          id: '7',
          title: 'العودة إلى المنطقة الآمنة',
          message: 'عاد أحمد داخل نطاق «المدرسة» بنجاح.',
          time: 'منذ ٤ ساعات',
          type: 'info',
          isRead: true,
        ),
      ],
    ));
  }

  Future<void> _onDismiss(
    AlertsDismiss event,
    Emitter<AlertsState> emit,
  ) async {
    if (state is AlertsLoaded) {
      final currentState = state as AlertsLoaded;
      final updatedAlerts =
          currentState.alerts.where((a) => a.id != event.alertId).toList();
      emit(currentState.copyWith(alerts: updatedAlerts));
    }
  }

  Future<void> _onMarkAsRead(
    AlertsMarkAsRead event,
    Emitter<AlertsState> emit,
  ) async {
    if (state is AlertsLoaded) {
      final currentState = state as AlertsLoaded;
      final updatedAlerts = currentState.alerts.map((a) {
        if (a.id == event.alertId) {
          return a.copyWith(isRead: true);
        }
        return a;
      }).toList();
      emit(currentState.copyWith(alerts: updatedAlerts));
    }
  }
}

class Alert {
  final String id;
  final String title;
  final String message;
  final String time;
  final String type;
  final bool isRead;

  Alert({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.isRead,
  });

  Alert copyWith({
    String? id,
    String? title,
    String? message,
    String? time,
    String? type,
    bool? isRead,
  }) {
    return Alert(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      time: time ?? this.time,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
    );
  }
}
