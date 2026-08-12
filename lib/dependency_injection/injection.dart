import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../core/services/api_client.dart';
import '../core/services/shell_navigation_service.dart';
import '../features/home/data/datasources/home_remote_data_source.dart';
import '../features/home/data/repositories/home_repository_impl.dart';
import '../features/home/domain/repositories/home_repository.dart';
import '../features/home/domain/usecases/get_profiles.dart';
import '../features/home/presentation/bloc/home_bloc.dart';

class DependencyInjection extends StatefulWidget {
  const DependencyInjection({super.key, required this.child});

  final Widget child;

  @override
  State<DependencyInjection> createState() => _DependencyInjectionState();
}

class _DependencyInjectionState extends State<DependencyInjection> {
  late final http.Client httpClient = http.Client();
  late final ApiClient apiClient = ApiClient(httpClient);
  late final ShellNavigationService shellNavigation = ShellNavigationService();
  late final HomeRemoteDataSource homeRemoteDataSource =
      RandomUserRemoteDataSource(apiClient);
  late final HomeRepository homeRepository = HomeRepositoryImpl(
    homeRemoteDataSource,
  );
  late final GetProfiles getProfiles = GetProfiles(homeRepository);

  @override
  void dispose() {
    httpClient.close();
    shellNavigation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiRepositoryProvider(
    providers: [
      RepositoryProvider<ApiClient>.value(value: apiClient),
      RepositoryProvider<ShellNavigationService>.value(value: shellNavigation),
      RepositoryProvider<HomeRepository>.value(value: homeRepository),
      RepositoryProvider<GetProfiles>.value(value: getProfiles),
    ],
    child: BlocProvider(
      create: (_) => HomeBloc(getProfiles)..add(const HomeRequested()),
      child: widget.child,
    ),
  );
}
