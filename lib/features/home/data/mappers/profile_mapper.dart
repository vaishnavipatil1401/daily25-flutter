import '../../../../core/helpers/profile_mock_helper.dart';
import '../../domain/profile.dart';
import '../models/response/random_user_response.dart';

extension RandomUserDtoMapper on RandomUserDto {
  Profile toDomain() {
    final seed = ProfileMockHelper.seedFor(id);
    return Profile(
      id: id,
      name: '$firstName $lastName',
      age: age,
      city: city,
      state: state,
      photo: largePicture,
      match: 72 + seed % 25,
      trust: 92 + seed % 8,
      distance: 2 + seed % 9,
      job: ProfileMockHelper.job(seed),
      height: "5'${2 + seed % 8}\"",
      bio: ProfileMockHelper.bio(seed),
      online: seed.isEven,
    );
  }
}
