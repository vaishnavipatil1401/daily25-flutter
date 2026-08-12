class HomeProfilesRequest {
  const HomeProfilesRequest({this.results = 20});

  final int results;

  Map<String, String> toQueryParameters() => {'results': '$results'};
}
