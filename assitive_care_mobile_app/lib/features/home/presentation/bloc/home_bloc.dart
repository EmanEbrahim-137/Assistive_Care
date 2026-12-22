import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/home_summary_model.dart';
import '../../data/repositories/home_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _repository;

  HomeBloc({HomeRepository? repository})
      : _repository = repository ?? HomeRepositoryImpl(),
        super(const HomeInitial()) {
    on<HomeLoadData>(_onLoadData);
    on<HomeNavigateToScreen>(_onNavigateToScreen);
  }

  Future<void> _onLoadData(
    HomeLoadData event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      final result = await _repository.fetchHomeSummary();
      emit(HomeLoaded(
        userName: result.data.childName,
        todayDate: result.data.todayDate,
        summary: result.data,
        isOffline: result.isOffline,
        isStale: result.isStale,
        lastUpdated: result.lastUpdated,
      ));
    } catch (e) {
      emit(HomeError('تعذر تحميل البيانات: $e'));
    }
  }

  Future<void> _onNavigateToScreen(
    HomeNavigateToScreen event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeNavigating(screenName: event.screenName));
    final result = await _repository.fetchHomeSummary();
    emit(HomeLoaded(
      userName: result.data.childName,
      todayDate: result.data.todayDate,
      summary: result.data,
      isOffline: result.isOffline,
      isStale: result.isStale,
      lastUpdated: result.lastUpdated,
    ));
  }
}
