part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeLoadData extends HomeEvent {
  const HomeLoadData();
}

class HomeNavigateToScreen extends HomeEvent {
  final String screenName;

  const HomeNavigateToScreen(this.screenName);

  @override
  List<Object?> get props => [screenName];
}
