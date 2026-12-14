import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeLoadData>(_onLoadData);
    on<HomeNavigateToScreen>(_onNavigateToScreen);
  }

  Future<void> _onLoadData(
    HomeLoadData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(HomeLoaded(
      userName: 'أحمد',
      todayDate: DateTime.now(),
    ));
  }

  Future<void> _onNavigateToScreen(
    HomeNavigateToScreen event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeNavigating(screenName: event.screenName));
    await Future.delayed(const Duration(milliseconds: 200));
    emit(HomeLoaded(
      userName: 'أحمد',
      todayDate: DateTime.now(),
    ));
  }
}
