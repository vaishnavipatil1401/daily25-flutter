import '../../../../core/result/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../profile.dart';
import '../repositories/home_repository.dart';

class GetProfiles implements UseCase<Result<List<Profile>>, NoParams> {
  const GetProfiles(this.repository);

  final HomeRepository repository;

  @override
  Future<Result<List<Profile>>> call(NoParams params) =>
      repository.getProfiles();
}
