part of 'home_bloc.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  List<Profile> get profiles => const [];
  int get index => 0;

  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded({required this.items, this.currentIndex = 0});

  final List<Profile> items;
  final int currentIndex;

  @override
  List<Profile> get profiles => items;

  @override
  int get index => currentIndex;

  HomeLoaded copyWith({List<Profile>? items, int? currentIndex}) => HomeLoaded(
    items: items ?? this.items,
    currentIndex: currentIndex ?? this.currentIndex,
  );

  @override
  List<Object?> get props => [items, currentIndex];
}

final class HomeRefreshing extends HomeState {
  const HomeRefreshing({required this.items, required this.currentIndex});

  final List<Profile> items;
  final int currentIndex;

  @override
  List<Profile> get profiles => items;

  @override
  int get index => currentIndex;

  @override
  List<Object?> get props => [items, currentIndex];
}

final class HomeFailure extends HomeState {
  const HomeFailure({required this.failure, this.previousProfiles = const []});

  final Failure failure;
  final List<Profile> previousProfiles;

  @override
  List<Profile> get profiles => previousProfiles;

  String get message => failure.message;

  @override
  List<Object?> get props => [failure, previousProfiles];
}
