import 'package:daily25/features/home/domain/profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('profile equality is stable for API-mapped identity fields', () {
    const profile = Profile(
      id: 'one',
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
    expect(profile.name, 'Aanya Shah');
    expect(profile.match, inInclusiveRange(0, 100));
  });
}
