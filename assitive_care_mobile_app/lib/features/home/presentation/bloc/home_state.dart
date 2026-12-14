part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final String userName;
  final DateTime todayDate;

  const HomeLoaded({
    required this.userName,
    required this.todayDate,
  });

  @override
  List<Object?> get props => [userName, todayDate];
}

class HomeNavigating extends HomeState {
  final String screenName;

  const HomeNavigating({required this.screenName});

  @override
  List<Object?> get props => [screenName];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
