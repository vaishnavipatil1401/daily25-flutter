import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  const Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.state,
    required this.photo,
    required this.match,
    required this.trust,
    required this.distance,
    required this.job,
    required this.height,
    required this.bio,
    required this.online,
  });
  final String id, name, city, state, photo, job, height, bio;
  final int age, match, trust, distance;
  final bool online;

  @override
  List<Object?> get props => [id, name, age, city, state, photo];
}
