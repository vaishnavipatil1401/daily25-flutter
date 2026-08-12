import 'dart:async' as async;
import 'dart:convert';
import 'dart:io';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/services/api_client.dart';
import '../models/request/home_profiles_request.dart';
import '../models/response/random_user_response.dart';

abstract interface class HomeRemoteDataSource {
  Future<List<RandomUserDto>> getProfiles(HomeProfilesRequest request);
}

class RandomUserRemoteDataSource implements HomeRemoteDataSource {
  const RandomUserRemoteDataSource(this.client);

  final ApiClient client;

  @override
  Future<List<RandomUserDto>> getProfiles(HomeProfilesRequest request) async {
    try {
      final endpoint = Uri.parse(
        '${ApiConstants.randomUserBaseUrl}${ApiConstants.usersPath}',
      ).replace(queryParameters: request.toQueryParameters());
      final response = await client.get(
        endpoint,
        timeout: ApiConstants.requestTimeout,
      );
      if (response.statusCode != HttpStatus.ok) {
        throw const ServerException();
      }
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      return RandomUserResponse.fromJson(body).results;
    } on ServerException {
      rethrow;
    } on SocketException {
      throw const NetworkException();
    } on async.TimeoutException {
      throw const TimeoutException();
    } on FormatException {
      throw const ParsingException();
    }
  }
}
