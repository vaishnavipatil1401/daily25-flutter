import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/profile.dart';
import '../../domain/usecases/get_profiles.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this.getProfiles) : super(const HomeInitial()) {
    on<HomeRequested>((event, emit) => _load(emit, false));
    on<HomeRefreshed>((event, emit) => _load(emit, true));
    on<ProfileDismissed>((event, emit) {
      final current = state;
      if (current is HomeLoaded && current.items.isNotEmpty) {
        emit(
          current.copyWith(
            currentIndex: (current.currentIndex + 1) % current.items.length,
          ),
        );
      }
    });
  }
  final GetProfiles getProfiles;
  Future<void> _load(Emitter<HomeState> emit, bool refresh) async {
    final previous = state.profiles;
    emit(
      refresh && previous.isNotEmpty
          ? HomeRefreshing(items: previous, currentIndex: state.index)
          : const HomeLoading(),
    );
    final result = await getProfiles(const NoParams());
    result.fold(
      onSuccess: (profiles) => emit(HomeLoaded(items: profiles)),
      onFailure: (failure) =>
          emit(HomeFailure(failure: failure, previousProfiles: previous)),
    );
  }
}
