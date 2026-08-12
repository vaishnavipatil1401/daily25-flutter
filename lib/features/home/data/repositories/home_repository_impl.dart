import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/profile.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';
import '../mappers/profile_mapper.dart';
import '../models/request/home_profiles_request.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this.remoteDataSource);

  final HomeRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<Profile>>> getProfiles() async {
    try {
      final response = await remoteDataSource.getProfiles(
        const HomeProfilesRequest(),
      );
      return Success(
        response.map((user) => user.toDomain()).toList(growable: false),
      );
    } on NetworkException catch (error) {
      return Error(NetworkFailure(error.message));
    } on TimeoutException catch (error) {
      return Error(TimeoutFailure(error.message));
    } on ParsingException catch (error) {
      return Error(ParsingFailure(error.message));
    } on ServerException catch (error) {
      return Error(ServerFailure(error.message));
    } catch (_) {
      return const Error(UnexpectedFailure());
    }
  }
}
