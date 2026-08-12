part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

final class HomeRequested extends HomeEvent {
  const HomeRequested();
}

final class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}

final class ProfileDismissed extends HomeEvent {
  const ProfileDismissed();
}
