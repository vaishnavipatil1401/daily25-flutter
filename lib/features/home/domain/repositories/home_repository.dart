import '../../../../core/result/result.dart';
import '../profile.dart';

abstract interface class HomeRepository {
  Future<Result<List<Profile>>> getProfiles();
}
