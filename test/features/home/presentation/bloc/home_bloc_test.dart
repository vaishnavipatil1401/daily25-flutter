import 'package:bloc_test/bloc_test.dart';
import 'package:daily25/core/error/failures.dart';
import 'package:daily25/core/result/result.dart';
import 'package:daily25/core/usecase/usecase.dart';
import 'package:daily25/features/home/domain/profile.dart';
import 'package:daily25/features/home/domain/repositories/home_repository.dart';
import 'package:daily25/features/home/domain/usecases/get_profiles.dart';
import 'package:daily25/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late HomeRepository repository;
  late GetProfiles getProfiles;

  const profile = Profile(
    id: '1',
    name: 'Aanya Shah',
    age: 25,
    city: 'Pune',
    state: 'Maharashtra',
    photo: 'photo',
    match: 92,
    trust: 98,
    distance: 4,
    job: 'Designer',
    height: '5\'5"',
    bio: 'Bio',
    online: true,
  );

  setUp(() {
    repository = _MockHomeRepository();
    getProfiles = GetProfiles(repository);
  });

  blocTest<HomeBloc, HomeState>(
    'requested emits loading then loaded',
    setUp: () => when(
      () => repository.getProfiles(),
    ).thenAnswer((_) async => const Success([profile])),
    build: () => HomeBloc(getProfiles),
    act: (bloc) => bloc.add(const HomeRequested()),
    expect: () => const [
      HomeLoading(),
      HomeLoaded(items: [profile]),
    ],
    verify: (_) => verify(() => repository.getProfiles()).called(1),
  );

  blocTest<HomeBloc, HomeState>(
    'requested emits typed failure',
    setUp: () => when(
      () => repository.getProfiles(),
    ).thenAnswer((_) async => const Error(NetworkFailure())),
    build: () => HomeBloc(getProfiles),
    act: (bloc) => bloc.add(const HomeRequested()),
    expect: () => const [HomeLoading(), HomeFailure(failure: NetworkFailure())],
  );

  blocTest<HomeBloc, HomeState>(
    'refresh preserves current cards while fetching',
    setUp: () => when(
      () => repository.getProfiles(),
    ).thenAnswer((_) async => const Success([profile])),
    build: () => HomeBloc(getProfiles),
    seed: () => const HomeLoaded(items: [profile]),
    act: (bloc) => bloc.add(const HomeRefreshed()),
    expect: () => const [
      HomeRefreshing(items: [profile], currentIndex: 0),
      HomeLoaded(items: [profile]),
    ],
  );

  test('use case forwards to repository', () async {
    when(
      () => repository.getProfiles(),
    ).thenAnswer((_) async => const Success([profile]));
    final result = await getProfiles(const NoParams());
    expect(result, isA<Success<List<Profile>>>());
  });
}
