import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'Please check your internet connection',
  ]);
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure([
    super.message = 'The request timed out. Please try again',
  ]);
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Unable to load recommendations']);
}

final class ParsingFailure extends Failure {
  const ParsingFailure([super.message = 'Invalid recommendations response']);
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Something went wrong']);
}
