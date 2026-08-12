import 'package:daily25/features/home/data/mappers/profile_mapper.dart';
import 'package:daily25/features/home/data/models/request/home_profiles_request.dart';
import 'package:daily25/features/home/data/models/response/random_user_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('request serializes the required result count', () {
    expect(const HomeProfilesRequest(results: 20).toQueryParameters(), {
      'results': '20',
    });
  });

  test('response DTO maps API fields and deterministic mock fields', () {
    final dto = RandomUserDto.fromJson({
      'login': {'uuid': 'stable-id'},
      'name': {'first': 'Aanya', 'last': 'Shah'},
      'dob': {'age': 25},
      'location': {'city': 'Pune', 'state': 'Maharashtra'},
      'picture': {'large': 'https://example.com/photo.jpg'},
    });

    final first = dto.toDomain();
    final second = dto.toDomain();
    expect(first.name, 'Aanya Shah');
    expect(first.city, 'Pune');
    expect(first.match, second.match);
    expect(first.job, second.job);
  });
}
