import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/utils/paginated_response.dart';
import '../../../../core/fixtures/alerts_fixture.dart';

part 'alerts_event.dart';
part 'alerts_state.dart';

class AlertsBloc extends Bloc<AlertsEvent, AlertsState> {
  AlertsBloc() : super(AlertsInitial()) {
    on<AlertsLoadData>(_onLoadData);
    on<AlertsLoadMore>(_onLoadMore);
    on<AlertsDismiss>(_onDismiss);
    on<AlertsMarkAsRead>(_onMarkAsRead);
  }

  Future<void> _onLoadData(
    AlertsLoadData event,
    Emitter<AlertsState> emit,
  ) async {
    emit(AlertsLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    
    final allAlertsData = AlertsFixture.mockAlerts;
    final allAlerts = allAlertsData.map((data) => Alert(
      id: data['id'] as String,
      title: data['title'] as String,
      message: data['message'] as String,
      time: data['time'] as String,
      type: data['type'] as String,
      isRead: data['isRead'] as bool,
    )).toList();
    
    final pageSize = 10;
    final firstPage = allAlerts.take(pageSize).toList();
    
    emit(AlertsLoaded(
      response: PaginatedResponse(
        data: firstPage,
        total: allAlerts.length,
        page: 1,
        pageSize: pageSize,
      ),
      allAlerts: allAlerts,
    ));
  }

  Future<void> _onLoadMore(
    AlertsLoadMore event,
    Emitter<AlertsState> emit,
  ) async {
    if (state is! AlertsLoaded) return;
    
    final currentState = state as AlertsLoaded;
    if (!currentState.response.hasMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    await Future.delayed(const Duration(milliseconds: 300));

    final nextPage = currentState.response.page + 1;
    final startIndex = (nextPage - 1) * currentState.response.pageSize;
    final endIndex = startIndex + currentState.response.pageSize;
    
    final nextPageData = currentState.allAlerts.sublist(
      startIndex,
      endIndex.clamp(0, currentState.allAlerts.length),
    );

    final newResponse = currentState.response.copyWith(
      data: [...currentState.response.data, ...nextPageData],
      page: nextPage,
    );

    emit(currentState.copyWith(
      response: newResponse,
      isLoadingMore: false,
    ));
  }

  Future<void> _onDismiss(
    AlertsDismiss event,
    Emitter<AlertsState> emit,
  ) async {
    if (state is AlertsLoaded) {
      final currentState = state as AlertsLoaded;
      final updatedAllAlerts = currentState.allAlerts.where((a) => a.id != event.alertId).toList();
      final updatedData = currentState.response.data.where((a) => a.id != event.alertId).toList();
      
      emit(currentState.copyWith(
        allAlerts: updatedAllAlerts,
        response: currentState.response.copyWith(
          data: updatedData,
          total: updatedAllAlerts.length,
        ),
      ));
    }
  }

  Future<void> _onMarkAsRead(
    AlertsMarkAsRead event,
    Emitter<AlertsState> emit,
  ) async {
    if (state is AlertsLoaded) {
      final currentState = state as AlertsLoaded;
      final updatedAllAlerts = currentState.allAlerts.map((a) {
        if (a.id == event.alertId) {
          return a.copyWith(isRead: true);
        }
        return a;
      }).toList();
      
      final updatedData = currentState.response.data.map((a) {
        if (a.id == event.alertId) {
          return a.copyWith(isRead: true);
        }
        return a;
      }).toList();
      
      emit(currentState.copyWith(
        allAlerts: updatedAllAlerts,
        response: currentState.response.copyWith(
          data: updatedData,
        ),
      ));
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
