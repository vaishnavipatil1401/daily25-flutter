class RandomUserResponse {
  const RandomUserResponse({required this.results});

  factory RandomUserResponse.fromJson(Map<String, dynamic> json) {
    final values = json['results'] as List<dynamic>?;
    if (values == null) throw const FormatException('Missing results');
    return RandomUserResponse(
      results: values
          .map((value) => RandomUserDto.fromJson(_asMap(value, 'result')))
          .toList(growable: false),
    );
  }

  final List<RandomUserDto> results;
}

class RandomUserDto {
  const RandomUserDto({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.city,
    required this.state,
    required this.largePicture,
  });

  factory RandomUserDto.fromJson(Map<String, dynamic> json) {
    final login = _asMap(json['login'], 'login');
    final name = _asMap(json['name'], 'name');
    final dob = _asMap(json['dob'], 'dob');
    final location = _asMap(json['location'], 'location');
    final picture = _asMap(json['picture'], 'picture');
    return RandomUserDto(
      id: _asString(login['uuid'], 'login.uuid'),
      firstName: _asString(name['first'], 'name.first'),
      lastName: _asString(name['last'], 'name.last'),
      age: _asInt(dob['age'], 'dob.age'),
      city: _asString(location['city'], 'location.city'),
      state: _asString(location['state'], 'location.state'),
      largePicture: _asString(picture['large'], 'picture.large'),
    );
  }

  final String id, firstName, lastName, city, state, largePicture;
  final int age;
}

Map<String, dynamic> _asMap(Object? value, String field) {
  if (value is Map<String, dynamic>) return value;
  throw FormatException('Invalid $field');
}

String _asString(Object? value, String field) {
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Invalid $field');
}

int _asInt(Object? value, String field) {
  if (value is int) return value;
  throw FormatException('Invalid $field');
}
