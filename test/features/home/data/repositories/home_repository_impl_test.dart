import 'package:daily25/core/error/exceptions.dart';
import 'package:daily25/core/error/failures.dart';
import 'package:daily25/core/result/result.dart';
import 'package:daily25/features/home/data/datasources/home_remote_data_source.dart';
import 'package:daily25/features/home/data/models/request/home_profiles_request.dart';
import 'package:daily25/features/home/data/models/response/random_user_response.dart';
import 'package:daily25/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRemoteDataSource implements HomeRemoteDataSource {
  _FakeRemoteDataSource(this.action);

  final Future<List<RandomUserDto>> Function() action;

  @override
  Future<List<RandomUserDto>> getProfiles(HomeProfilesRequest request) =>
      action();
}

void main() {
  const user = RandomUserDto(
    id: 'stable',
    firstName: 'Aanya',
    lastName: 'Shah',
    age: 25,
    city: 'Pune',
    state: 'Maharashtra',
    largePicture: 'photo',
  );

  test('maps response DTOs into domain profiles', () async {
    final repository = HomeRepositoryImpl(
      _FakeRemoteDataSource(() async => const [user]),
    );
    final result = await repository.getProfiles();
    expect(result, isA<Success>());
    result.fold(
      onSuccess: (profiles) => expect(profiles.single.name, 'Aanya Shah'),
      onFailure: (_) => fail('Expected success'),
    );
  });

  test('maps network exception into NetworkFailure', () async {
    final repository = HomeRepositoryImpl(
      _FakeRemoteDataSource(() async => throw const NetworkException()),
    );
    final result = await repository.getProfiles();
    result.fold(
      onSuccess: (_) => fail('Expected failure'),
      onFailure: (failure) => expect(failure, isA<NetworkFailure>()),
    );
  });

  test('maps parsing exception into ParsingFailure', () async {
    final repository = HomeRepositoryImpl(
      _FakeRemoteDataSource(() async => throw const ParsingException()),
    );
    final result = await repository.getProfiles();
    result.fold(
      onSuccess: (_) => fail('Expected failure'),
      onFailure: (failure) => expect(failure, isA<ParsingFailure>()),
    );
  });
}
